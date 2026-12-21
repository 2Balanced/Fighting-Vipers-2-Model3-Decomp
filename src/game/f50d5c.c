/* FUNC 0x50D5C 0x28 */
#include "player.h"

extern int D_115768;
extern Player *D_7511C;
extern HitPlace *point_shown;

register Player *g asm("r14");

/* Sets which of the 32 places of player 0's body a debug window shows. Nothing calls it. */
void set_point_shown(void)
{
    g = D_7511C;
    point_shown = &g->places[D_115768];
}
