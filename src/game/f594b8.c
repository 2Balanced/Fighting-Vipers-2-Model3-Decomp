/* FUNC 0x594B8 0x6C */
#include "cloth.h"

extern void mtx_push(Shape *);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern int pmg_draw_model();
extern void mtx_pop(void);

/* Draws the ball that stands for a part of the body. */
void draw_shape_ball(Shape *s)
{
    mtx_push(s);
    mtx_translate(s->x, s->y, s->z);
    mtx_scale(s->r, s->r, s->r);
    pmg_draw_model(0x12D5);
    mtx_pop();
}
