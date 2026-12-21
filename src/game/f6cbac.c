/* FUNC 0x6CBAC 0xF8 */
#include "stage.h"

extern void pmg_push_state(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void view_set_matrix(void);
extern void view_set_priority(int);
extern void pmg_new_node(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);
extern void pmg_pop_state(void);
extern float test_model_x, test_model_y, test_model_z;
extern int vol0, vol1, vol2;
extern unsigned char stage_no;
extern int ground_piece_no;
extern Ground ground_layer_1[], ground_layer_2[];

/* Draws one piece of the ground, chosen in a debug window. Nothing calls it. */
void ground_draw_one(void)
{
    short *p, *q;

    pmg_push_state();
    mtx_push();
    mtx_identity();
    view_set_matrix();
    view_set_priority(3);
    pmg_new_node();
    mtx_translate(test_model_x, test_model_y, test_model_z);
    mtx_rot_z_back((unsigned short)vol2 << 8);
    mtx_rot_y_back((unsigned short)vol1 << 8);
    mtx_rot_x_back(((unsigned short)vol0 << 8) - 0x4000);
    p = ground_layer_1[stage_no].models;
    q = ground_layer_2[stage_no].models;
    if (p[ground_piece_no] != -1)
        pmg_draw_model(p[ground_piece_no]);
    if (q[ground_piece_no] != -1)
        pmg_draw_model(q[ground_piece_no]);
    mtx_pop();
    pmg_pop_state();
}
