/* FUNC 0x4BC2C 0x64 */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(short);

/* Gets up with the first of the moves at p, or with the third when the fighter lies face down. */
void rise_with_move(char *p, unsigned char b)
{
    int v = g->action.w;

    if (b == 0)
        v &= ~0x7C;
    if (g->mot_kind & 0x100) {
        p += 4;
        v |= 0x80;
    }
    g->action.w = v;
    set_motion(*(short *)p);
    g->pos.y = g->ypos_adjust;
}
