/* FUNC 0x56BF0 0xDC */
#include "model.h"

extern int loc_or_pol_num;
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

extern ModelData CROM_MODEL_DATA[];
extern float test_model_x, test_model_y, test_model_z;
extern int vol0, vol1, vol2;

/* Draws the model of the window POLYGON_TEST. */
void polygon_test_step(void)
{
    /* The frame (0x40C0) has room for 0x40A0 bytes below s that the code
       never touches: an unused local buffer, kept for the layout. */
    char buf[0x40A0];
    struct { short a; short b; } s;
    short *p = (short *)&loc_or_pol_num;

    if (CROM_MODEL_DATA[loc_or_pol_num].size != 0) {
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
    mtx_translate(test_model_x, test_model_y, test_model_z);
    mtx_rot_z_back((unsigned short)vol2 << 8);
    mtx_rot_y_back((unsigned short)vol1 << 8);
    mtx_rot_x_back((unsigned short)vol0 << 8);
    pmg_draw_model(loc_or_pol_num);
    mtx_pop();
    pmg_pop_state();
}
