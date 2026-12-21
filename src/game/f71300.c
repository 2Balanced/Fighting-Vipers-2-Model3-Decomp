/* FUNC 0x71300 0x3FC */
/* RODATA 0xB4190 */
#include "player.h"
#include "stage.h"

register Player *g2 asm("r15");

extern Player *player0_ptr, *player1_ptr;
extern Stage *stage_records[], **cur_stage;
extern const unsigned char course[][4][2];
extern unsigned char match_point_1p, match_point_vs, course_ways[], fighter_used[], board_switches, round_end,
    who_plays,
    course_way, random_chara, survival_mode, stage_no, continue_count;
extern signed char match_no;
extern int game_timer, rounds_to_win, vs_match_count, stage_sounds;
extern void survival_choose_match(void), choose_random_stage(void), foe_choose_costume(void);
extern void player_load_textures(unsigned char);
extern signed char random_fighter(unsigned char);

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
