/* FUNC 0x56BF0 0xDC */
#include "model.h"

extern int D_115754;
extern void pmg_push_state(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void view_set_matrix(void);
extern void view_set_priority(int);
extern void pmg_open_node(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_draw_model();
extern void mtx_pop(void);
extern void pmg_pop_state(void);
extern void send_test_models(void *);

extern ModelData D_FFDCB000[];
extern float D_581468, D_58146C, D_581470;
extern unsigned short D_580ECA, D_580EC6, D_580EC2;

/* Draws the model of the window POLYGON_TEST. */
void polygon_test_step(void)
{
    /* The frame (0x40C0) has room for 0x40A0 bytes below s that the code
       never touches: an unused local buffer, kept for the layout. */
    char buf[0x40A0];
    struct { short a; short b; } s;
    short *p = (short *)&D_115754;

    if (D_FFDCB000[D_115754].size != 0) {
        s.a = p[1];
        s.b = -1;
        send_test_models(&s);
    }
    pmg_push_state();
    mtx_push();
    mtx_identity();
    view_set_matrix();
    view_set_priority(3);
    pmg_open_node();
    mtx_translate(D_581468, D_58146C, D_581470);
    mtx_rot_z_back(D_580ECA << 8);
    mtx_rot_y_back(D_580EC6 << 8);
    mtx_rot_x_back(D_580EC2 << 8);
    pmg_draw_model(D_115754);
    mtx_pop();
    pmg_pop_state();
}
