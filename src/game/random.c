/* FUNC 0x70E84 0x978 */
/* RODATA 0xB4100 */

/* The order of the opponents and the stages */

#include "player.h"
#include "stage.h"
#include "book.h"
#include "text.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char who_plays, survival_mode, survival_stage_no, stage_no, text_layer[], sub_mode_request;
extern unsigned char *effect_ptr, fighter_used[16], stage_used[], match_point_1p, match_point_vs;
extern unsigned char course_ways[], board_switches, round_end, course_way, random_chara, continue_count;
extern unsigned char match_no;
extern int rounds_to_win, stage_sounds, irq_buttons_pressed, mode_timer, tex_send_flag, game_timer;
extern int vs_match_count;
extern Stage *stage_records[], **cur_stage;
static const TextLine vsTotal[], vsOne[];
extern NumberName chara_numbers[];
extern Fights vs_diagram[];
extern Bookkeeping bookkeep;
extern signed char vs_diagram_cursor, vs_diagram_chara, test_page_no, test_page_cursor;
extern char vs_cursor_text[];
extern unsigned int frame_count;
extern Player *player0_ptr, *player1_ptr;

extern void clear_text_layer(void);
void draw_vs_diagram_of(NumberName *);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern unsigned char random_hash(void);
extern void player_load_textures(int);

void foe_choose_costume(void);
void survival_choose_match(void);
void adv_choose_fighter(Player *o, unsigned char b);
void next_fighter(Player *o);

/* The course against the computer

   course_choose_match takes the next match from here: the stage and the opponent. The second
   way is for a player who has won the last match with more than half of the life ahead of the
   opponent, or with a super K.O. BM waits at the end, and KUHN is hidden just before. */

/* By the number of the match: the stage and the opponent, first the usual way, then the other one.
   The last two pairs are never taken. */
const unsigned char course[][4][2] = {
    {{9, 10}, {0, 9}, {0, 9}, {0, 9}},
    {{1, 11}, {0, 9}, {0, 9}, {0, 9}},
    {{7}, {11, 6}, {0, 9}, {0, 9}},
    {{2, 2}, {10, 7}, {0, 9}, {0, 9}},
    {{6, 1}, {0, 9}, {0, 9}, {0, 9}},
    {{12, 3}, {5, 4}, {0, 9}, {0, 9}},
    {{8, 5}, {3, 8}, {0, 9}, {0, 9}},
    {{0, 9}, {3, 12}, {0, 9}, {0, 9}},
    {{4, 9}, {0, 9}, {0, 9}, {0, 9}},
    {{0, 9}, {0, 9}, {0, 9}, {0, 9}},
};

const unsigned char survival_charas[] = {
    1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 14, 9, 1, 9,
    10, 9, 5, 9, 7, 9, 11, 9, 4, 9, 6, 9, 2, 9, 0, 9, 3, 9, 8, 9, 13, 12, 9, 9, 9, 9, 9, 9, 9,
    9, 9, 9, 0, 0, 0, 0,
};

/* A text in line n of a table that begins at y. */
static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, text_layer, x, y + n, 0, 0);
}

/* Sets the time to 64 frames, or 0 if no texture is waiting. Nothing calls it. */
void wait_for_textures_64(void)
{
    mode_timer = 0x40;
    if (tex_send_flag == 0)
        mode_timer = 0;
}

/* The task "get_game_info" begins anew. */
void foe_info_reset(void)
{
    effect_ptr[0x44] = 0xFF;
}

/* Lets the fighters come up again, all but 9, 12 and 15. KUHN and DELSOL (13 and 14) may do so only
   now and then, and once they have been found; if a is 1, DELSOL even before that and KUHN never. */
void random_fighters_reset(unsigned char a)
{
    unsigned char *p = fighter_used;
    int i;

    for (i = 0; i <= 15; i++, p++) {
        switch (i) {
        case 9:
        case 12:
        case 15:
            *p = 1;
            break;
        case 14:
            if ((a == 1 || bookkeep.delsol_found != 0) && !(frame_count & 3))
                *p = 0;
            else
                *p = 1;
            break;
        case 13:
            if (a == 0 && bookkeep.kuhn_found != 0 && !(frame_count & 7))
                *p = 0;
            else
                *p = 1;
            break;
        default:
            *p = 0;
            break;
        }
    }
}

/* Picks at random a fighter who hasn't come up yet. */
signed char random_fighter(unsigned char c)
{
    unsigned char i;
    unsigned int n;

    i = random_hash() & 0xF;
    n = 0;
    while (1) {
        if (fighter_used[i] == 0)
            break;
        n++;
        i++;
        if (i > 15)
            i = 0;
        if (n > 15)
            random_fighters_reset(c);
    }
    fighter_used[i] = 1;
    return i;
}

/* The next fighter for both sides. Nothing calls it. */
void next_fighters(void)
{
    next_fighter(player0_ptr);
    next_fighter(player1_ptr);
}

/* The next fighter for one side. */
void next_fighter(Player *o)
{
    signed char v = o->chara + 1;

    if (v >= 15)            /* the compiler turns this into v &= -(v < 15) */
        v = 0;
    o->chara = v;
}

/* All stages may come up again: 1 marks the ones that may not. Stage 4 is free only now and then,
   and only once KUHN has been found. */
void random_stages_reset(void)
{
    int i;
    unsigned char *p = stage_used;

    for (i = 0; i <= 26; i++, p++) {
        switch (i) {
        case 0:
        case 13: case 14: case 15: case 16: case 17: case 18: case 19:
        case 20: case 21: case 22: case 23: case 24: case 25: case 26:
            *p = 1;
            break;
        case 4:
            if (bookkeep.kuhn_found != 0 && (frame_count & 7) == 0)
                *p = 0;
            else
                *p = 1;
            break;
        default:
            *p = 0;
            break;
        }
    }
}

/* Picks at random a stage that hasn't come up yet. */
signed char random_stage(void)
{
    unsigned char i;
    unsigned int n;

    i = random_hash() % 27;
    n = 0;
    while (1) {
        if (stage_used[i] == 0)
            break;
        n++;
        i++;
        if (i > 26)
            i = 0;
        if (n > 26)
            random_stages_reset();
    }
    stage_used[i] = 1;
    return i;
}

/* A stage and two fighters for the fight of the attract mode. */
void adv_choose_match(void)
{
    stage_no = random_stage();
    adv_choose_fighter(player0_ptr, 0);
    adv_choose_fighter(player1_ptr, 1);
}

/* Chooses one of the two fighters for the fight of the attract mode. */
void adv_choose_fighter(Player *o, unsigned char b)
{
    o->chara = random_fighter(0);
    o->color = b;
}

/* Picks the stage of a match at random. */
void choose_random_stage(void)
{
    stage_no = random_stage();
}

/* The computer's fighter gets the other costume if both sides have the same fighter. */
void foe_choose_costume(void)
{
    Player *p, *q;

    p = player0_ptr;
    q = player1_ptr;
    if (who_plays == 2) {
        p = q;
        q = player0_ptr;
    }
    q->color = 0;
    if ((*(int *)&p->chara & 0xFFFF0000) == (*(int *)&q->chara & 0xFFFF0000))
        q->color = 1;
}

/* The next match: stage, opponent and number of rounds, by how well the last one went. The bonus
   stage also asks for a time below 175 seconds for each round to win, but game_timer is the time
   left in the last round, 60 seconds at most: a slip of the original. */
void course_choose_match(void)
{
    unsigned char n = 0xFF, m;
    signed char c;
    float d, max;

    c = match_no;
    if (survival_mode != 0) {
        survival_choose_match();
        return;
    }
    if (board_switches & 0x80) {
        if (c < 1 || c > 9) {
            for (;;)
                ;
        }
    }
    switch (who_plays) {
    case 3:
        vs_match_count++;
        rounds_to_win = match_point_vs;
        choose_random_stage();
        n = stage_no;
        break;
    case 1:
    case 2:
        if (who_plays == 1) {
            max = player0_ptr->energy_max;
            d = (float)player0_ptr->energy - (float)player1_ptr->energy;
        } else {
            max = player1_ptr->energy_max;
            d = (float)player1_ptr->energy - (float)player0_ptr->energy;
        }
        switch (c) {
        case 3:
        case 6:
            if (d > max * 0.5 || round_end == 3)
                course_way = 1;
            else
                course_way = 0;
            break;
        case 7:
            if (course_way == 1 && (d > max * 0.5 || round_end == 3))
                course_way = 1;
            else
                course_way = 0;
            break;
        case 8:
            if (course_way == 1 && (d > max * 0.5 || round_end == 3) && game_timer < rounds_to_win * 0x2BC0 &&
                continue_count == 0) {
                course_way = 1;
            } else {
                match_no = ++c;
                course_way = 0;
            }
            break;
        case 4:
            break;
        case 1:
        case 2:
        case 5:
        case 9:
        default:
            course_way = 0;
            break;
        }
        course_ways[c] = course_way;
        n = course[c - 1][course_way][0];
        m = course[c - 1][course_way][1];
        rounds_to_win = match_point_1p;
        if (random_chara != 0 && c != 9 && c != 8)
            m = random_fighter(1);
        else
            fighter_used[m] = 1;
        g2 = player0_ptr;
        if (who_plays != 2)
            g2 = g2->enemy;
        g2->chara = m;
        foe_choose_costume();
        if (who_plays == 1)
            player_load_textures(1);
        else
            player_load_textures(0);
        break;
    case 0:
        break;
    default:
        if (board_switches & 0x80) {
            for (;;)
                ;
        }
        break;
    }
    stage_no = n;
    cur_stage = &stage_records[stage_no];
    stage_sounds = (int)stage_records[stage_no]->sounds;
}

/* The next match in the survival mode, by a list of its own. */
void survival_choose_match(void)
{
    Player *p;
    unsigned char idx;

    if (who_plays == 1)
        p = player1_ptr;
    else
        p = player0_ptr;
    idx = match_no;
    rounds_to_win = 1;
    stage_no = survival_stage_no;
    cur_stage = (int)&stage_records[survival_stage_no];
    stage_sounds = (int)stage_records[survival_stage_no]->sounds;

    p->chara = (idx <= 0x3A) ? survival_charas[idx - 1] : 9;
    foe_choose_costume();

    if (match_no == 1 || survival_mode == 2)
        player_load_textures(0);
    if (match_no == 1 || survival_mode == 1)
        player_load_textures(1);
}
