/* FUNC 0x5ED48 0x2070 */
/* RODATA 0xB1610 */
/* DATA 0x279658 */

/* The selection screen */

#include "camera.h"
#include "player.h"
#include "task.h"
#include "pad.h"
#include "book.h"

register Entry *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Camera *camera_ptr;
extern unsigned char match_winner, who_plays, match_no, survival_mode, entry_players, smooth_paused;
extern unsigned char random_chara, country, stage_no, raxel_guitar_2[], demo_state, loaded_colors[];
extern unsigned char loaded_charas[], kuhn_shown, delsol_shown, board_switches, entry_found_now;
extern unsigned char picture_fade_kind, champion, chute_type, coin_setting_no;
extern int mode_timer, debug_switches, entry_timer, choose_sounds[], choose_sounds_2[];
extern int choose_sounds_asia[], game_flags, tex_send_flag, vblank_count;
extern Chara *chara_records[];
extern float entry_start_x[2], picture_fade_fog;
extern unsigned short tiles_survival_mode[], tiles_random_mode[], tiles_line_insert_coin[];
extern unsigned short tiles_line_credits[], tiles_line_waiting_jp[], tiles_line_waiting[];
extern unsigned short tiles_line_insert_more[], tiles_line_press_start[], tiles_line_free_play[];
extern Bookkeeping bookkeep;
extern signed char credit_to_start, entry_costumes[4], entry_kept_cursors[4], entry_last_costumes[4];
extern signed char entry_last_cursors[4];
extern const signed char individual_settings[];
extern char rank_st[][4], rank_nd[][4], rank_rd[][4], rank_th[][4], D_2796AC[][4];
extern Entry *entry1_ptr, *entry2_ptr;
extern unsigned int entry_still_times[2];
extern Player *player0_ptr, *player1_ptr;
extern Pad player_pads[];

extern void random_fighters_reset(unsigned char);
extern void sound_play_game(int);
extern void pmg_set_defaults(void);
extern void pads_set_repeat(int, int);
extern void load_stage_record(void);
extern void clear_layers_0_2(void);
extern void foe_info_reset(void);
extern void draw_select_back(void);
extern void player_reset_armor(void);
extern void player_load_textures(unsigned char);
extern void draw_tiles();
extern void task_stop(int);
extern void clear_layers_0_1(void);
extern void view_set_priority(int);
extern void pmg_new_node(void);
extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);
extern void player_place(signed char, float, float, float, short);
extern void erase_picture(int, short, short, short);
extern void draw_picture(int, short, short, short);
extern void erase_tiles(short, short, short, short, short);
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);

void entry_step(void);
void entry_init(void);
void entry_move_cursor(void);
void entry_note_time(void);
void entry_land_fighters(void);
void entry_check_done(void);
void entry_show_fighters(int);
void entry_show_fighter(void);
int entry_split_costumes(void);
int entry_start_task(int a, Entry *o, int mask);
signed char fighter_at_cursor(signed char i);

/* What both players point at on the selection screen

   rank_marks_old is a copy of the signs rank_st to rank_th (adv.c) that nothing uses. */

char rank_marks_old[][4] = {
    "\010",
    "\011",
    "\012",
    "\013",
};

signed char entry_cursors[4] = {0, 10};

/* Places of both fighters on the selection screen

   Player 1 stands on the left, player 2 on the right, facing each other. A fighter that has
   just been chosen comes down from above (entry_land_fighters). select_start_x only goes into
   entry_start_x, which nothing reads. */

const float select_start_x[] = {-4.0, 4.0};

const float select_x[] = {-1.0, 1.0};

const unsigned short select_yang[] = {16384, 49152};

const int select_busy_bits[] = {1, 2};

const int select_busy_bits_2[] = {8, 16};

/* The tasks "entry1" and "entry2", first call: a player chooses a fighter. */
void entry_task(void)
{
    entry_players = 0;
    if (entry1_ptr->flag & 7)
        entry_players = 1;
    if (entry2_ptr->flag & 7)
        entry_players |= 2;
    camera_ptr->cam_mode = 0;
    if (cur->no == 0)
        player0_ptr->pose_no = 0;
    else
        player1_ptr->pose_no = 0;
    cur->routine = entry_step;
    smooth_paused = 1;
    entry_init();
}

/* One frame of the choice of a fighter: cursor, costume, the button that decides, then the fighters
   on the ground. */
void entry_step(void)
{
    int b;
    int *p;

    if (!(debug_switches & 0x4000000) && !(cur->flag & 0xA)) {
        b = cur->buttons;
        if (cur->no == 0) {
            g = player0_ptr;
            g2 = player1_ptr;
            p = &((int *)&player_pads)[0];
        } else {
            g = player1_ptr;
            g2 = player0_ptr;
            p = &((int *)&player_pads)[4];
        }
        if (!(cur->flag & 0x20)) {
            if (entry_timer > 0x5F)
                entry_move_cursor();
            if (b & 7) {
                if (b & 2)
                    g->pose_no = 2;
                else
                    g->pose_no = b & 1;
                if (*p & 2) {
                    random_chara = 1;
                    random_fighters_reset(1);
                }
            }
            if ((b & 0xF) || entry_timer <= 0x3E) {
                entry_note_time();
                if (country == 3)
                    sound_play_game(choose_sounds_asia[g->chara]);
                else if (g->color == 0)
                    sound_play_game(choose_sounds[g->chara]);
                else
                    sound_play_game(choose_sounds_2[g->chara]);
                cur->flag |= 0x20;
            }
        }
    }
    entry_land_fighters();
    entry_check_done();
}

/* Starts the task of each player who pressed start. */
void entry_start_tasks(void)
{
    int p = game_flags;

    p = entry_start_task(p, entry1_ptr, 0x20000000);
    p = entry_start_task(p, entry2_ptr, 0x10000000);
    game_flags = p;
}

/* Starts a player's task if its bit is set in the flags, and returns the flags without it. */
int entry_start_task(int a, Entry *o, int mask)
{
    if (o->flag & 6)
        return a;
    if ((a & mask) == 0)
        return a;
    o->routine = entry_task;
    o->flag = 5;
    entry_timer = 0x524;
    return a & ~mask;
}

/* Sets up the screen on which the fighter is chosen. */
void entry_init(void)
{
    Player *tbl[2];
    Player *p;
    Camera *c;
    Entry *o;

    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    pmg_set_defaults();
    pads_set_repeat(0x14, 0xA);
    stage_no = 0x1A;
    load_stage_record();
    clear_layers_0_2();
    foe_info_reset();
    draw_select_back();
    if (player_pads[0].held & 0x200)
        raxel_guitar_2[0] = 1;
    if (player_pads[1].held & 0x200)
        raxel_guitar_2[1] = 1;
    if (player_pads[0].held & 0x100)
        raxel_guitar_2[0] = 0;
    if (player_pads[1].held & 0x100)
        raxel_guitar_2[1] = 0;
    c = camera_ptr;
    c->pos.x = 0;
    c->pos.y = 0.6f;
    c->pos.z = 3.1f;
    c->xang = 0;
    c->yang = 0;
    c->zang = 0;
    c->view_ang = 0x2000;
    c->cam_mode = 0;
    o = cur;
    entry_still_times[0] = 0;
    entry_still_times[1] = 0;
    if (entry_cursors[0] == entry_cursors[1])
        entry_split_costumes();
    if (demo_state != 0) {
        loaded_colors[0] = loaded_colors[1] = 0xFF;
        loaded_charas[0] = loaded_charas[1] = 0xFF;
        demo_state = 0;
    }
    if (tex_send_flag != 0) {
        loaded_colors[0] = loaded_colors[1] = 0xFF;
        loaded_charas[0] = loaded_charas[1] = 0xFF;
    }
    if ((entry_players & 1) || (entry1_ptr->flag & 2)) {
        g = player0_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursors[0]);
        p->color = entry_costumes[0];
        p->ypos_adjust = chara_records[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(0);
        entry_start_x[0] = select_start_x[0];
    }
    if ((entry_players & 2) || (entry2_ptr->flag & 2)) {
        g = player1_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursors[1]);
        p->color = entry_costumes[1];
        p->ypos_adjust = chara_records[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(1);
        entry_start_x[1] = select_start_x[1];
    }
    g = tbl[o->no];
    o->flag &= ~0x20;
    if (survival_mode != 0)
        draw_tiles(tiles_survival_mode, 0x26, 0x15, 8, 0);
    kuhn_shown = 0;
    delsol_shown = 0;
}

/* Moves the cursor and changes the costume. Hidden fighters appear by the bookkeeping, or with up
   held at the edge. */
void entry_move_cursor(void)
{
    Entry *o = cur;

    entry_kept_cursors[o->no] = entry_kept_cursors[o->no];
    entry_last_cursors[o->no] = entry_cursors[o->no];
    entry_last_costumes[o->no] = entry_costumes[o->no];
    entry_still_times[0]++;
    entry_still_times[1]++;
    if ((board_switches & 0xC0) == 0xC0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xE;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xE)
                entry_cursors[o->no] = 0;
        }
    } else if (bookkeep.kuhn_found != 0 || kuhn_shown != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xC;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xC)
                entry_cursors[o->no] = 0;
        }
    } else if (bookkeep.delsol_found != 0 && bookkeep.bonus_won != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && entry_cursors[o->no] == 0 && entry_timer > 0x480) {
                entry_cursors[o->no] = 0xC;
                kuhn_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]--;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] < 0)
                    entry_cursors[o->no] = 0xB;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && entry_cursors[o->no] == 0xA) {
                entry_cursors[o->no] = 0xC;
                kuhn_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]++;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] > 0xB)
                    entry_cursors[o->no] = 0;
            }
        }
    } else if (bookkeep.delsol_found != 0 || delsol_shown != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xB;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xB)
                entry_cursors[o->no] = 0;
        }
    } else {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && entry_cursors[o->no] == 0 && entry_timer > 0x480) {
                entry_cursors[o->no] = 0xB;
                delsol_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]--;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] < 0)
                    entry_cursors[o->no] = 0xA;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && entry_cursors[o->no] == 0xA) {
                entry_cursors[o->no] = 0xB;
                delsol_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]++;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] > 0xA)
                    entry_cursors[o->no] = 0;
            }
        }
    }
    entry_found_now = 0;
    if (entry_cursors[0] != entry_cursors[1] || (entry_players & 3) != 3) {
        if (player_pads[o->no].pressed & 0x200)
            entry_costumes[o->no] = !entry_costumes[o->no];
        if (player_pads[o->no].pressed & 0x100)
            entry_costumes[o->no] = !entry_costumes[o->no];
    }
    if (entry_cursors[o->no] != entry_last_cursors[o->no])
        entry_still_times[o->no] = 0;
    if (entry_costumes[o->no] != entry_last_costumes[o->no] ||
        entry_cursors[o->no] != entry_last_cursors[o->no]) {
        o->flag &= ~0x20;
        if (entry_cursors[0] == entry_cursors[1]) {
            if (entry_players & 1) {
                if (entry_players & 2) {
                    entry_show_fighters(entry_split_costumes());
                    return;
                }
            }
        }
        entry_show_fighter();
    }
}

/* The fighter under the player's cursor is loaded and shown. */
void entry_show_fighter(void)
{
    Player *tbl[2];
    Entry *o;
    Player *p;

    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    o = cur;
    sound_play_game(0xA02C0D);
    g = tbl[o->no];
    p = g;
    p->chara = fighter_at_cursor(entry_cursors[o->no]);
    p->color = entry_costumes[o->no];
    player_reset_armor();
    p->flag &= ~1;
    player_load_textures(o->no);
}

/* State of the selection screen

   By player: the choice of the last frame, the costume and that of the last frame, a copy of the
   choice, a place nothing reads, and when the player decided. */

signed char entry_last_cursors[4] = {0, 10};

signed char entry_costumes[4] = {0};

signed char entry_last_costumes[4] = {0};

int D_279678 = 0;

signed char entry_kept_cursors[4] = {0, 10};

float entry_start_x[] = {-4.0, 4.0};

int entry_decide_times[] = {0};

/* Loads and shows both fighters, if their costumes had to change as well. */
void entry_show_fighters(int sel)
{
    Player *tbl[2];
    Player *p;
    Entry *o;

    o = cur;
    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    sound_play_game(0xA02C0D);
    if ((sel & 1) || ((unsigned char)entry_cursors[0]) != ((unsigned char)entry_last_cursors[0])) {
        g = player0_ptr;
        p = g;
        p->chara = fighter_at_cursor(((unsigned char)entry_cursors[0]));
        p->color = entry_costumes[0];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(0);
    }
    if ((sel & 2) || ((unsigned char)entry_cursors[1]) != ((unsigned char)entry_last_cursors[1])) {
        g = player1_ptr;
        p = g;
        p->chara = fighter_at_cursor(((unsigned char)entry_cursors[1]));
        p->color = entry_costumes[1];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(1);
    }
    g = tbl[o->no];
}

int entry_decide_time_2 = 0;

/* The choice is over: stops both fighters' tasks and lets the picture fade into white. */
void entry_end(void)
{
    int zero;

    pads_set_repeat(0x18, 1);
    task_stop(player0_ptr);
    task_stop(player1_ptr);
    (*(IntPair *)&entry_decide_times).p2 = 0;
    (*(IntPair *)&entry_decide_times).p1 = 0;
    zero = 0;
    entry_players = zero;
    clear_layers_0_1();
    picture_fade_kind = 1;
    smooth_paused = zero;
    picture_fade_fog = 0.0f;
}

/* Draws the row of fighters, for each player the cursor with the fighter under it, and the seconds
   left. */
void draw_select(void)
{
    unsigned short digit[10] = { 0x122B, 0x123A, 0x1206, 0x1224, 0x126E, 0x127B, 0x124E, 0x125F, 0x1297, 0x12A1 };
    unsigned short model[12] = { 0x12A2, 0x1273, 0x12B8, 0x1226, 0x1260, 0x12BC, 0x12BA, 0x1240, 0x124F, 0, 0x1251, 0x1271 };
    float x[11] = { -2.5f, -2.0f, -1.5f, -1.0f, -0.5f, 0.0f, 0.5f, 1.0f, 1.5f, 2.0f, 2.5f };
    unsigned int t;
    unsigned short hi, lo;

    if ((*(*(int **)&entry1_ptr) | *((int *)entry2_ptr)) & 1) {
        view_set_priority(3);
        pmg_new_node();
        mtx_push();
        t = (unsigned short)entry_timer >> 6;
        hi = t / 10;
        mtx_identity();
        mtx_translate(-2.0f, 2.25f, -3.0f);
        pmg_draw_model(digit[hi]);
        lo = t % 10;
        mtx_translate(0.35f, 0, 0);
        pmg_draw_model(digit[lo]);
        mtx_identity();
        mtx_translate(0, -1.0f, -4.0f);
        pmg_draw_model(0x127D);
        if ((entry_players & 1) && entry_cursors[0] <= 10) {
            mtx_identity();
            mtx_translate(x[entry_cursors[0]], -1.0f, -4.0f);
            pmg_draw_model(model[fighter_at_cursor(entry_cursors[0])]);
            pmg_draw_model(0x12C7);
            pmg_draw_model(0x127F);
        }
        if ((entry_players & 2) && entry_cursors[1] <= 10) {
            mtx_identity();
            mtx_translate(x[entry_cursors[1]], -1.0f, -4.0f);
            pmg_draw_model(model[fighter_at_cursor(entry_cursors[1])]);
            pmg_draw_model(0x12C8);
            pmg_draw_model(0x1280);
        }
        if ((entry_players & 1) && (entry_players & 2) && entry_cursors[0] == entry_cursors[1] &&
            entry_cursors[0] <= 10) {
            mtx_identity();
            mtx_translate(x[entry_cursors[0]], -1.0f, -4.0f);
            pmg_draw_model(0x1281);
        }
        mtx_pop();
    }
}

/* The number of the fighter at a place of the row. */
signed char fighter_at_cursor(signed char i)
{
    signed char tbl[15] = {
        0x0B, 0x01, 0x07, 0x05,
        0x02, 0x08, 0x00, 0x04,
        0x06, 0x03, 0x0A, 0x0E,
        0x0D, 0x09, 0x0C
    };

    return tbl[i];
}

#define SIDE(n, p) \
    if (!(tex_send_flag & select_busy_bits[n]) && !(tex_send_flag & select_busy_bits_2[n]) && \
        tex_send_flag >= 0) { \
        if (p->flag & 1) { \
            p->pos.y -= 0.5; \
            if (p->pos.y <= p->ypos_adjust + 0.0) \
                p->pos.y = p->ypos_adjust + 0.0; \
        } else if ((entry_players & (1 << n)) || (*((int **)&entry1_ptr)[n] & 2)) { \
            player_place(n, select_x[n], 8.0f, -1.5f, select_yang[n]); \
            return; \
        } \
    } else \
        p->flag &= ~1;
/* The fighters chosen come down to the ground as soon as they are loaded. */
void entry_land_fighters(void)
{
    Player *p;

    p = ((Player **)&player0_ptr)[0];
    SIDE(0, p)
    p = ((Player **)&player0_ptr)[1];
    SIDE(1, p)
}

/* Notes who plays: 1 the first player, 2 the second, 3 both. */
void note_who_plays(void)
{
    int v = *(*(int **)&entry1_ptr);

    who_plays = 0;
    if (v & 6)
        who_plays = 1;
    if (*((int *)entry2_ptr) & 6)
        who_plays += 2;
}

/* The names of the fighters chosen, and RANDOM MODE. */
void draw_select_names(void)
{
    unsigned short t[2][16] = {
        { 0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC, 0xCE, 0xCE, 0xD0, 0xD2, 0xC1, 0xD4, 0xD6, 0xCE },
        { 0xBF, 0xC1, 0xC2, 0xC5, 0xC7, 0xC9, 0xCB, 0xCD, 0xCF, 0xCE, 0xD1, 0xD3, 0xC0, 0xD5, 0xD7, 0xCE },
    };

    if (entry_players & 1) {
        if (entry_cursors[0] == 0xD)
            erase_picture(0xBE, 2, 0x1C, 0);
        else
            draw_picture(t[entry_costumes[0]][fighter_at_cursor(entry_cursors[0])], 2, 0x1C, 0);
    }
    if (entry_players & 2) {
        if (entry_cursors[1] == 0xD)
            erase_picture(0xBE, 0x22, 0x1C, 0);
        else
            draw_picture(t[entry_costumes[1]][fighter_at_cursor(entry_cursors[1])], 0x22, 0x1C, 0);
    }
    if (random_chara != 0 && entry_timer > 0xF && survival_mode == 0)
        draw_tiles(tiles_random_mode, 0x26, 0x15, 8, 0);
}

/* Both chose the same fighter: one of them gets the other costume. Returns whose changed. */
int entry_split_costumes(void)
{
    signed char old[2] = { entry_costumes[0], entry_costumes[1] };
    int r = 0;

    switch (who_plays) {
    case 1:
        entry_costumes[1] = !entry_costumes[0];
        break;
    case 2:
        entry_costumes[0] = !entry_costumes[1];
        break;
    case 3:
        if (champion == 1)
            entry_costumes[1] = !entry_costumes[0];
        else
            entry_costumes[0] = !entry_costumes[1];
        break;
    case 0:
    default:
        if (entry_decide_times[0] != 0 || entry_decide_times[1] != 0) {
            if (entry_decide_times[0] <= entry_decide_times[1])
                entry_costumes[0] = !entry_costumes[1];
            else
                entry_costumes[1] = !entry_costumes[0];
        } else {
            if (entry_still_times[0] >= entry_still_times[1])
                entry_costumes[1] = !entry_costumes[0];
            else
                entry_costumes[0] = !entry_costumes[1];
        }
        break;
    }
    if (entry_costumes[0] != old[0])
        r |= 1;
    if (entry_costumes[1] != old[1])
        r |= 2;
    return r;
}

/* The player is done when the fighter chosen stands on the ground. */
void entry_check_done(void)
{
    Entry *o = cur;
    Player *tbl[4];
    Player *sel;
    int flags;

    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    sel = tbl[o->no];
    if (!(sel->flag & 1))
        return;
    flags = o->flag;
    if (!(flags & 0x20))
        return;
    if (sel->pos.y <= sel->ypos_adjust + 0.0)
        o->flag = flags | 8;
}

/* Keeps the places of both cursors. Nothing calls it. */
void entry_keep_cursors(void)
{
    entry_kept_cursors[0] = entry_cursors[0];
    entry_kept_cursors[1] = entry_cursors[1];
}

/* Notes when the player has decided. */
void entry_note_time(void)
{
    entry_decide_times[cur->no] = entry_timer;
}

unsigned char select_credits_step = 0;

unsigned char kuhn_shown = 0;

unsigned char delsol_shown = 0;

unsigned char entry_found_now = 0;

/* Signs behind the places of the ranking

   The characters 8 to 11 of the font are "ST", "ND", "RD" and "TH". Before them how long each
   player's choice has stood. */

unsigned int entry_still_times[] = {0, 0};

/* The blinking messages on the free side during the choice: INSERT COIN(S), PRESS START BUTTON,
   credits or wins. */
void draw_select_credits(void)
{
    unsigned short x[2] = { 6, 0x24 };
    unsigned short x2[2] = { 6, 0x24 };
    char buf[4];
    unsigned char win[2] = { bookkeep.left[0], bookkeep.left[1] };
    unsigned short *spr[7] = { tiles_line_insert_coin, tiles_line_credits, tiles_line_waiting_jp,
        tiles_line_waiting, tiles_line_insert_more, tiles_line_press_start, tiles_line_free_play };
    int k = 0;
    int s;
    int side;

    if (entry_players & 1) {
        if (entry_players & 2)
            return;
        /* Dead: side is set again below. Some test like this stood here: without it the compiler sees that k is 0
           and loads the constant instead of copying k. Which one can't be read from the code any more. */
        if (entry_players == 1)
            side = 0;
        else if (entry_players == 2)
            side = 1;
        s = k;
    } else {
        s = (entry_players >> 1) & 1;
    }
    side = s ^ 1;
    if (!(vblank_count & 0x3F))
        select_credits_step++;
    if (select_credits_step > 2)
        select_credits_step = 0;
    if (chute_type == 0) {
        if (win[0] == 0) {
            switch (select_credits_step) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (country == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[0] < credit_to_start) {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (coin_setting_no == 0x1B) {
            switch (select_credits_step) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((vblank_count & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[0]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (credit_to_start > 1) {
                    if (country != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    } else {
        if (win[side] == 0) {
            switch (select_credits_step) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (country == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[side] < credit_to_start) {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (individual_settings[(signed char)coin_setting_no] == 0x1B) {
            switch (select_credits_step) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((vblank_count & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[side]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (credit_to_start > 1) {
                    if (country != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    }
}

/* The cursors at the ends of the row, the first costumes. */
void entry_reset(void)
{
    (*(BytePair *)&entry_kept_cursors).p1 = 0;
    (*(BytePair *)&entry_last_cursors).p1 = 0;
    (*(BytePair *)&entry_cursors).p1 = 0;
    (*(BytePair *)&entry_kept_cursors).p2 = 10;
    (*(BytePair *)&entry_last_cursors).p2 = 10;
    (*(BytePair *)&entry_cursors).p2 = 10;
    (*(BytePair *)&entry_last_costumes).p2 = 0;
    (*(BytePair *)&entry_costumes).p2 = 0;
    (*(BytePair *)&entry_last_costumes).p1 = 0;
    (*(BytePair *)&entry_costumes).p1 = 0;
    entry_start_x[0] = -4.0f;
    entry_start_x[1] = 4.0f;
}
