/* FUNC 0x595A8 0x7C */
#include "cloth.h"

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern int pmg_draw_model();
extern void mtx_pop(void);

/* Draws the cylinder along y that stands for a part of the body. */
void draw_shape_cylinder_y(Shape *s)
{
    float diff;

    diff = s->to - s->from;
    mtx_push();
    mtx_translate(s->x, s->from, s->z);
    mtx_scale(s->r, diff, s->r);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
