/* FUNC 0x6670C 0x4B0 */
/* RODATA 0xB1E98 */
#include "camera.h"

extern Camera *D_7515C;
extern float D_580D5C;
extern unsigned char D_581456, D_58145A, D_58FD98;
extern unsigned short D_5818CC;
extern int D_483274, D_4832A4, D_4832B4, D_4832E4;
extern int D_581950, D_58FD50, D_591D14;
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
    if (D_58FD98 == 7 && (D_58FD50 & 0x3800000) && D_581456 == 1) {
        D_5818CC = 0;
        D_580D5C = D_58145A == 3 ? 0.0f : 1.0f;
    } else {
        D_580D5C += 0.015625f;
        if (D_580D5C >= 1.0) {
            D_580D5C = 1.0f;
            if (!(D_591D14 & 0x4000000) && D_581950 == 0)
                D_5818CC += 0x20;
        }
    }
    mtx_identity();
    if (D_483274 == 0) {
        pmg_push_state();
        light_set_direction(-0.3471f, -0.3863f, -0.8546f);
        light_set_direct(D_580D5C);
        light_set_ambient(0, 1.0f);
        pmg_new_node();
        mtx_push();
        mtx_translate(0, -0.75f, -17.0f);
        mtx_turn_y(D_5818CC - 0x2000);
        if (!(D_581950 & 1) && D_7515C->cam_mode != 3)
            pmg_draw_model(0x826);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (D_4832A4 == 0) {
        pmg_push_state();
        if (D_7515C->cam_mode != 3) {
            light_set_direction(-0.854f, -0.3863f, -0.3484f);
            light_set_direct(1.0f);
            light_set_ambient(0.6f, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(-17.0f, -0.75f, 0);
        mtx_turn_y(D_5818CC + 0x6000);
        if (!(D_581950 & 8) && D_7515C->cam_mode != 3)
            pmg_draw_model(0x828);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (D_4832E4 == 0) {
        pmg_push_state();
        if (D_7515C->cam_mode != 3) {
            light_set_direction(0.3471f, -0.3863f, 0.8546f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(0, -0.75f, 17.0f);
        mtx_turn_y(D_5818CC - 0x6000);
        if (!(D_581950 & 4) && D_7515C->cam_mode != 3)
            pmg_draw_model(0x82A);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (D_4832B4 == 0) {
        pmg_push_state();
        if (D_7515C->cam_mode != 3) {
            light_set_direction(0.836f, -0.4311f, -0.3395f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(17.0f, -0.75f, 0);
        mtx_turn_y(D_5818CC - 0x6000);
        if (!(D_581950 & 2) && D_7515C->cam_mode != 3)
            pmg_draw_model(0x82B);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    mtx_pop();
}
