/* FUNC 0x593E4 0xD4 */
/* DATA 0x2765D4 */
#include "cloth.h"

extern void mtx_push(void);
extern void mtx_load(void *);
extern void mtx_pop(void);
extern void draw_shape_ball(void *);
extern void draw_shape_cylinder_x(void *);
extern void draw_shape_cylinder_y(void *);
extern void draw_shape_cylinder_z(void *);

/* Debugging: the shapes drawn on the fighter's chest, a ball (kind 0) and cylinders along Z, X and
   Y (1 to 3); kind 4 ends the list. */
Solid cloth_test_shapes[] = {
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {1, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {2, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {3, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {4},
};

/* Shows the shapes that stand for the body of a fighter. */
void draw_cloth_shapes(char *arg)
{
    char *base = arg + 0x6338;
    Solid *r;

    mtx_push();
    for (r = cloth_test_shapes; r->kind != 4; r++) {
        mtx_load(base + r->bone * 0x30);
        switch (r->kind) {
        case 0: draw_shape_ball(&r->shape); break;
        case 1: draw_shape_cylinder_z(&r->shape); break;
        case 2: draw_shape_cylinder_x(&r->shape); break;
        case 3: draw_shape_cylinder_y(&r->shape); break;
        }
    }
    mtx_pop();
}
