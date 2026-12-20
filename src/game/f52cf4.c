/* FUNC 0x52CF4 0x24 */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

/* Tells the weapon's two bones where their matrices go. */
void weapon_set_matrices(Node *o, int n)
{
    o[0].mtx = g->mtx[n][24];
    o[1].mtx = g->mtx[n][25];
}
