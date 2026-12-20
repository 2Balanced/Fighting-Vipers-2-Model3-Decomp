/* FUNC 0x59624 0x84 */
#include "cloth.h"

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_rot_x_back(int);
extern int pmg_draw_model();
extern void mtx_pop(void);

/* Draws the cylinder along z that stands for a part of the body. */
void draw_shape_cylinder_z(Shape *s)
{
    float v = s->to - s->from;

    mtx_push();
    mtx_translate(s->x, s->y, s->from);
    mtx_scale(s->r, s->r, v);
    mtx_rot_x_back(-0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
