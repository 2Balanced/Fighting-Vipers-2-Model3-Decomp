/* FUNC 0x73C80 0x230 */
#include "scene.h"

extern Scene *D_580DF0;
extern unsigned short D_580DF4, D_580DD8, D_29290A, D_29290C;
extern unsigned char D_580DCC;
extern short D_580DD2;
extern Object *D_274DB4[8];
extern void object_make_pose(Object *p);
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(void *);
extern void mtx_scale(float, float, float);
extern void pmg_draw_model();

/* Film: moves and draws the moving objects of the scene. */
void demo_draw_objects(void)
{
    Scene *sc = D_580DF0;
    int i;

    D_580DF4 += D_29290A;
    D_580DD8 += D_29290C;
    if (sc->fighter == 5 && D_580DCC == 2)
        return;
    for (i = 0; i < 8; i++) {
        Object *p = D_274DB4[i];
        short *m;
        float s;

        if (p->on == 0)
            continue;
        p->frame = D_580DD2;
        object_make_pose(p);
        mtx_push();
        m = p->models;
        s = p->scale;
        mtx_load(p->mtx[0]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[0]);
        mtx_load(p->mtx[1]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[1]);
        mtx_load(p->mtx[2]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[2]);
        if (m[3] > 0) {
            int show = 1;

            if ((sc->fighter == 3 && D_580DD2 > 0x4D) || (sc->fighter == 0 && D_580DD2 > 0xAD)
                || (sc->fighter == 2 && D_580DD2 > 0x154)
                || (sc->fighter == 8 && D_580DD2 >= 0x51 && D_580DD2 <= 0x9D)
                || (sc->fighter == 10 && D_580DD2 >= 0x27 && D_580DD2 <= 0x4D)
                || (sc->fighter == 7 && ((D_580DD2 >= 0x3A && D_580DD2 <= 0x4A) || (D_580DD2 >= 0x83 && D_580DD2 <= 0xCC))))
                show = 0;
            if (show) {
                mtx_load(p->mtx[3]);
                mtx_scale(s, s, s);
                pmg_draw_model(m[3]);
            }
        }
        mtx_pop();
    }
}
