/* FUNC 0x4804C 0x4C */
#include "player.h"

/* Moves all 28 matrices by the way the fighter was pushed. */
void player_move_matrices(Player *o)
{
    float dx = o->coli_total.x, dy = o->coli_total.y, dz = o->coli_total.z;
    float (*p)[12] = o->mtx[0];
    int i;

    for (i = 0; i < 28; i++, p++) {
        (*p)[9] += dx;
        (*p)[10] += dy;
        (*p)[11] += dz;
    }
}
