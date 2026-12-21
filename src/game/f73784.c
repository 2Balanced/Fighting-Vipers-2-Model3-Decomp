/* FUNC 0x73784 0x1EC */
#include "player.h"
#include "scene.h"

extern unsigned char board_switches, demo_show_light_axes;
extern short demo_frame;
extern Scene *demo_scene;
extern Player *demo_fighter;
extern float demo_obj_scale, demo_obj_xpos, demo_obj_ypos, demo_obj_zpos;
extern unsigned short demo_obj_xang, demo_obj_yang, demo_obj_zang;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_z(int), mtx_turn_y(int), mtx_turn_x(int);
extern void model_set_texture_offset();
extern void pmg_draw_model();
extern void demo_draw_far_lights(void), draw_light_axes(void);
extern void demo_set_light(Scene *);

/* Film: draws the things of the scene. */
void demo_draw_things(void)
{
    Scene *st = demo_scene;
    Thing **p = st->things;

    for (; *p != 0; p++) {
        if (st->fighter == 6 && demo_frame <= 0x68)
            break;
        mtx_push();
        mtx_identity();
        if (board_switches & 1) {
            mtx_translate((*p)->pos.x + demo_obj_xpos, (*p)->pos.y + demo_obj_ypos,
                          (*p)->pos.z + demo_obj_zpos);
            mtx_turn_z((*p)->zang + demo_obj_xang);
            mtx_turn_y((*p)->yang + demo_obj_yang);
            mtx_turn_x((*p)->xang + demo_obj_zang);
            {
                float s = (*p)->scale * demo_obj_scale;

                mtx_scale(s, s, s);
            }
        } else {
            mtx_translate((*p)->pos.x, (*p)->pos.y, (*p)->pos.z);
            mtx_turn_z((*p)->zang);
            mtx_turn_y((*p)->yang);
            mtx_turn_x((*p)->xang);
            {
                float s = (*p)->scale;

                mtx_scale(s, s, s);
            }
        }
        if ((*p)->by_fighter == 1)
            model_set_texture_offset(0, demo_fighter->no * 8, -1);
        pmg_draw_model((*p)->model);
        mtx_pop();
    }
    if ((st->stage == 0x15 || st->stage == 0x16) && st->fighter != 6)
        demo_draw_far_lights();
    demo_set_light(st);
    if (demo_show_light_axes != 0)
        draw_light_axes();
}
