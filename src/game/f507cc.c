/* FUNC 0x507CC 0x24 */
/* RODATA 0xA2374 */
#include "player.h"

register Player *g asm("r14");
register Player *cur asm("r12");

/* Puts a fighter at x with the angle y. */
void mot_test_place(float x, Player *o, short y)
{
    g = o;
    g->pos.x = x;
    g->yang = y;
    cur = g;
    g->pos.z = 0.0f;
}
