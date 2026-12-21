/* FUNC 0x6670C 0x4B0 */
/* RODATA 0xB1E98 */
#include "camera.h"

extern Camera *camera_ptr;
extern float museum_light;
extern unsigned char round_no, who_plays, main_mode;
extern unsigned short exhibit_yang;
extern int ground_clip_1[][7];
extern int knocked_pieces, sub_mode_mask, debug_switches;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void), pmg_push_state(void), pmg_pop_state(void);
extern void mtx_translate(float, float, float);
extern void light_set_direct(float), light_set_ambient(float, float),
    light_set_direction(float, float, float);
extern void pmg_new_node(void);
extern void pmg_draw_model(int);
extern void mtx_turn_y(short);

/* The four exhibits of the stage MUSEUM on their turning stands, each in its own light: the skeleton
   of a dinosaur, an early aeroplane, a space station and a steam engine. */
void museum_draw_exhibits(void)
{
    mtx_push();
    if (main_mode == 7 && (sub_mode_mask & 0x3800000) && round_no == 1) {
        exhibit_yang = 0;
        museum_light = who_plays == 3 ? 0.0f : 1.0f;
    } else {
        museum_light += 0.015625f;
        if (museum_light >= 1.0) {
            museum_light = 1.0f;
            if (!(debug_switches & 0x4000000) && knocked_pieces == 0)
                exhibit_yang += 0x20;
        }
    }
    mtx_identity();
    if (ground_clip_1[1][3] == 0) {
        pmg_push_state();
        light_set_direction(-0.3471f, -0.3863f, -0.8546f);
        light_set_direct(museum_light);
        light_set_ambient(0, 1.0f);
        pmg_new_node();
        mtx_push();
        mtx_translate(0, -0.75f, -17.0f);
        mtx_turn_y(exhibit_yang - 0x2000);
        if (!(knocked_pieces & 1) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x826);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[3][1] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(-0.854f, -0.3863f, -0.3484f);
            light_set_direct(1.0f);
            light_set_ambient(0.6f, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(-17.0f, -0.75f, 0);
        mtx_turn_y(exhibit_yang + 0x6000);
        if (!(knocked_pieces & 8) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x828);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[5][3] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(0.3471f, -0.3863f, 0.8546f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(0, -0.75f, 17.0f);
        mtx_turn_y(exhibit_yang - 0x6000);
        if (!(knocked_pieces & 4) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x82A);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[3][5] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(0.836f, -0.4311f, -0.3395f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(17.0f, -0.75f, 0);
        mtx_turn_y(exhibit_yang - 0x6000);
        if (!(knocked_pieces & 2) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x82B);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    mtx_pop();
}
