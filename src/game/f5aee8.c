/* FUNC 0x5AEE8 0xA8 */
#include "player.h"

extern unsigned char round_end, round_winner;
extern Player *D_7511C, *D_75120;
extern char D_2371CC[], D_237658[], D_2374D4[], D_237350[];
extern void draw_tiles(char *, int, int, int, int);

/* DRAW, TIME IS UP, PERFECT or K.O. */
void draw_judgement(void)
{
    Player *r;

    if (round_winner == 2)
        draw_tiles(D_2371CC, 8, 0xc, 0x15, 0);
    else if (round_end == 2)
        draw_tiles(D_237658, 8, 0xc, 0x15, 0);
    else {
        if (round_winner == 0)
            r = D_7511C;
        else
            r = D_75120;
        if (r->energy == r->energy_max)
            draw_tiles(D_2374D4, 8, 0xc, 0x15, 0);
        else
            draw_tiles(D_237350, 8, 0xc, 0x15, 0);
    }
}
