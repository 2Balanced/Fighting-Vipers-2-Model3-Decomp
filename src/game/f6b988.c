/* FUNC 0x6B988 0x68 */
#include "player.h"

register Player *g asm("r14");

extern int atan2_angle(float, float);

/* The pedals of CHARLIE's bike, its third part, turn with the line from one foot to the other while
   the bike has a motion of its own. The first test, r14 != -0x5E45, is the address of worn compared
   with -1. */
void player_turn_pedals(void)
{
    float *a = g->mtx[0][17];
    float *b = g->mtx[0][22];
    PartModel *s = &g->worn;

    if (s != (PartModel *)-1 && (g->weapon_flag & 0x20))
        s[2].held_yang = 0x8000 - atan2_angle(a[10] - b[10], a[11] - b[11]);
}
