/* FUNC 0x66068 0x3E8 */
/* RODATA 0xB1E38 */
#include "camera.h"

extern Camera *camera_ptr;
extern unsigned char all_walls_shown;
extern int arena_view_bits, knocked_pieces;
extern void mtx_push(void), mtx_pop(void), pmg_push_state(void), pmg_pop_state(void);
extern void mtx_translate(float, float, float), mtx_set_translate(float, float, float);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);
extern void light_set_direct(float), light_set_ambient(float, float);

/* The six helicopters around the ring of the stage HANGAR, whole or, once a fighter was thrown into
   them, broken in two. */
void hangar_draw_pieces(void)
{
    float lx, ly, lz;

    pmg_push_state();
    light_set_direct(1.0f);
    light_set_ambient(1.0f, 1.0f);
    lx = 0.4697f;
    ly = -0.4839f;
    lz = 0.7205f;
    if (all_walls_shown | (arena_view_bits & 0x20000000)) {
        if (knocked_pieces & 1) {
            mtx_push();
            mtx_set_translate(-12.0f, 2.5f, 9.0f);
            mtx_turn_y(0x71C7);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else {
            pmg_draw_model(0x6BE);
        }
        if (knocked_pieces & 2) {
            mtx_push();
            mtx_set_translate(-3.4f, 2.5f, 10.7f);
            mtx_turn_y(0x6000);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (camera_ptr->cam_mode != 3) {
            pmg_draw_model(0x6BF);
        }
        if (knocked_pieces & 4) {
            mtx_push();
            mtx_set_translate(5.0f, 2.5f, 14.1f);
            mtx_turn_y(0x4E38);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (camera_ptr->cam_mode != 3) {
            pmg_draw_model(0x6BC);
        }
    }
    lx = 0.011f;
    ly = -0.4512f;
    lz = -0.8923f;
    if (knocked_pieces & 8) {
        mtx_push();
        mtx_set_translate(18.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6BD);
    }
    if (knocked_pieces & 0x10) {
        mtx_push();
        mtx_set_translate(35.9f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6C0);
    }
    if (knocked_pieces & 0x20) {
        mtx_push();
        mtx_set_translate(53.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6C1);
    }
    pmg_pop_state();
}
