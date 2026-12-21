/* FUNC 0x5AEE8 0xA8 */
#include "player.h"

extern unsigned char round_end, round_winner;
extern Player *player0_ptr, *player1_ptr;
extern char tiles_judge_draw[], tiles_judge_time_is_up[], tiles_judge_perfect[], tiles_judge_ko[];
extern void draw_tiles(char *, int, int, int, int);

/* DRAW, TIME IS UP, PERFECT or K.O. */
void draw_judgement(void)
{
    Player *r;

    if (round_winner == 2)
        draw_tiles(tiles_judge_draw, 8, 0xc, 0x15, 0);
    else if (round_end == 2)
        draw_tiles(tiles_judge_time_is_up, 8, 0xc, 0x15, 0);
    else {
        if (round_winner == 0)
            r = player0_ptr;
        else
            r = player1_ptr;
        if (r->energy == r->energy_max)
            draw_tiles(tiles_judge_perfect, 8, 0xc, 0x15, 0);
        else
            draw_tiles(tiles_judge_ko, 8, 0xc, 0x15, 0);
    }
}
