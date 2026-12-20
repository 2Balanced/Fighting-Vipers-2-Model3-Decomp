/* FUNC 0x59524 0x84 */
#include "cloth.h"

extern void mtx_push(float);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_rot_z_back(int);
extern int pmg_draw_model();
extern void mtx_pop(void);

/* Draws the cylinder along x that stands for a part of the body. */
void draw_shape_cylinder_x(Shape *s)
{
    float v[4];

    v[3] = s->to - s->from;
    mtx_push(v[3]);
    mtx_translate(s->from, s->y, s->z);
    mtx_scale(v[3], s->r, s->r);
    mtx_rot_z_back(0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
