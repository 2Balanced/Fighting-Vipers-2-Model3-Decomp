/* FUNC 0x50D5C 0x28 */
#include "player.h"

extern int D_115768;
extern Player *D_7511C;
extern HitPlace *D_580CB0;

register Player *g asm("r14");

/* Sets which of the 32 places of player 0's body a debug window shows. Nothing calls it. */
void set_point_shown(void)
{
    g = D_7511C;
    D_580CB0 = &g->places[D_115768];
}
