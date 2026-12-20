/* FUNC 0x586DC 0xEC */
#include "cloth.h"
#include "player.h"

register struct { unsigned int w0; } *cur asm("r12");

extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(void *);
extern void mtx_point_to(Vec3 *, float, float, float);

/* Puts a piece back into the shape it starts with. */
void cloth_reset(Player *w, RamObject *s, Swing *c)
{
    Vec3 *p, *d;
    int i, j, m, n;
    float (*mt)[12];
    Vec3 v;                        /* unused: it only sizes the frame (0x40) */

    mtx_push();
    mt = w->mtx[0];
    mtx_load(mt[c->bone]);
    m = s->rows;
    p = s->source;
    d = s->points;
    n = s->columns;
    for (i = 0; i < m; i++) {
        for (j = 0; j < n; j++) {
            mtx_point_to(d, p->x, p->y, p->z);
            p++;
            d++;
        }
    }
    mtx_pop();
    cur->w0 &= ~4;
}
