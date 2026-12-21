/* FUNC 0x73C80 0x230 */
#include "scene.h"

extern Scene *demo_scene;
extern unsigned short heli_main_rotor, heli_tail_rotor, heli_main_speed, heli_tail_speed;
extern unsigned char demo_cut_no;
extern short demo_frame;
extern Object *moving_objects[8];
extern void object_make_pose(Object *p);
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(void *);
extern void mtx_scale(float, float, float);
extern void pmg_draw_model();

/* Film: moves and draws the moving objects of the scene. */
void demo_draw_objects(void)
{
    Scene *sc = demo_scene;
    int i;

    heli_main_rotor += heli_main_speed;
    heli_tail_rotor += heli_tail_speed;
    if (sc->fighter == 5 && demo_cut_no == 2)
        return;
    for (i = 0; i < 8; i++) {
        Object *p = moving_objects[i];
        short *m;
        float s;

        if (p->on == 0)
            continue;
        p->frame = demo_frame;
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

            if ((sc->fighter == 3 && demo_frame > 0x4D) || (sc->fighter == 0 && demo_frame > 0xAD)
                || (sc->fighter == 2 && demo_frame > 0x154)
                || (sc->fighter == 8 && demo_frame >= 0x51 && demo_frame <= 0x9D)
                || (sc->fighter == 10 && demo_frame >= 0x27 && demo_frame <= 0x4D)
                || (sc->fighter == 7 &&
                ((demo_frame >= 0x3A && demo_frame <= 0x4A) || (demo_frame >= 0x83 && demo_frame <= 0xCC))))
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
