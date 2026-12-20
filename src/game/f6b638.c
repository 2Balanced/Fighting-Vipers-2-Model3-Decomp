/* FUNC 0x6B638 0x9C */
#include "player.h"

register Player *g asm("r14");

extern void mtx_push(void);
extern void draw_worn(PartModel *, PartModel *);
extern void mtx_pop(void);

/* Draws what a fighter wears or holds besides the armour: guitar, skateboard, bicycle. */
void player_draw_worn(void)
{
    PartModel *p, *first;
    short v;

    first = p = &g->worn[0];
    if (p == (PartModel *)-1)
        return;
    mtx_push();
    for (;;) {
        if (g->weapon_flag & 1) {
            if (g->weapon_flag & 0x20)
                v = p->moving;
            else
                v = p->held;
        } else
            v = p->worn;
        if (v < 0)
            break;
        draw_worn(first, p);
        p++;
    }
    mtx_pop();
}
