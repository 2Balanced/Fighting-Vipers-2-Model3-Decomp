/* FUNC 0x58884 0x140 */
#include "cloth.h"
#include "player.h"

extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern int push_out_of_ball(float, float, float, void *, Vec3 *);
extern int push_out_of_cylinder_z(float, float, float, void *, Vec3 *);
extern int push_out_of_cylinder_x(float, float, float, void *, Vec3 *);
extern int push_out_of_cylinder_y(float, float, float, void *, Vec3 *);

/* Moves a point of the cloth out of the shapes that stand for the body. */
int cloth_out_of_body(Player *p, float x, float y, float z, Solid *s, Vec3 *v)
{
    int n = 0;
    float (*m)[12];

    v->x = x;
    v->y = y;
    v->z = z;
    mtx_push();
    m = p->mtx[0];
    for (; s->kind != 4; s++) {
        mtx_load(m[s->bone]);
        switch (s->kind) {
        case 0:
            n += push_out_of_ball(v->x, v->y, v->z, &s->shape, v);
            break;
        case 1:
            n += push_out_of_cylinder_z(v->x, v->y, v->z, &s->shape, v);
            break;
        case 2:
            n += push_out_of_cylinder_x(v->x, v->y, v->z, &s->shape, v);
            break;
        case 3:
            n += push_out_of_cylinder_y(v->x, v->y, v->z, &s->shape, v);
            break;
        }
    }
    mtx_pop();
    return n;
}
