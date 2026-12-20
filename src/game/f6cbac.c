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
extern float D_581468, D_58146C, D_581470;
extern unsigned short D_580ECA, D_580EC6, D_580EC2;
extern unsigned char D_58FD9F;
extern int D_580D64;
extern Ground D_75E5C[], D_75FA0[];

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
    mtx_translate(D_581468, D_58146C, D_581470);
    mtx_rot_z_back(D_580ECA << 8);
    mtx_rot_y_back(D_580EC6 << 8);
    mtx_rot_x_back((D_580EC2 << 8) - 0x4000);
    p = D_75E5C[D_58FD9F].models;
    q = D_75FA0[D_58FD9F].models;
    if (p[D_580D64] != -1)
        pmg_draw_model(p[D_580D64]);
    if (q[D_580D64] != -1)
        pmg_draw_model(q[D_580D64]);
    mtx_pop();
    pmg_pop_state();
}
