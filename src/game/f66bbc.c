/* FUNC 0x66BBC 0x1F0 */
/* RODATA 0xB1EE8 */
#include "camera.h"

extern Camera *camera_ptr;
extern unsigned char who_plays, drawing_view_2;
extern float scratch_mtx[];
extern int vblank_count;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *), mtx_store(float *);
extern void mtx_translate(float, float, float);
extern void points_outside_view(int, Vec3 *, unsigned char *);
extern void mtx_turn_x(int), mtx_turn_y(int), mtx_turn_z(int);
extern void pmg_draw_model(int);

/* A helicopter at a place and two angles, with turning rotors and a beam of light. */
void draw_helicopter(float x, float y, float z, short a, short b)
{
    Vec3 v[8] = {
        { -19.0f, -2.9f, -14.6f }, { 14.9f, -2.9f, -14.6f }, { 14.9f, -2.9f, 14.6f }, { -19.0f, -2.9f, 14.6f },
        { -19.0f, 4.1f, -14.6f }, { 14.9f, 4.1f, -14.6f }, { 14.9f, 4.1f, 14.6f }, { -19.0f, 4.1f, 14.6f }
    };
    unsigned char out[8];
    Camera *p = camera_ptr;
    unsigned char all;
    int i;

    mtx_push();
    if (who_plays == 3 && p->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(p->view2);
    else
        mtx_load(p->view);
    all = 0xFF;
    mtx_translate(x, y, z);
    points_outside_view(8, v, out);
    mtx_pop();
    for (i = 0; i < 8; i++)
        all &= out[i];
    mtx_push();
    mtx_translate(x, y, z);
    mtx_turn_x(a);
    mtx_turn_y(b);
    mtx_turn_z(a);
    mtx_store(scratch_mtx);
    if (all == 0) {
        pmg_draw_model(0x716);
        mtx_load(scratch_mtx);
        mtx_translate(0.3f, 4.0f, 0);
        mtx_turn_y((unsigned short)vblank_count << 13);
        pmg_draw_model(0x72F);
        mtx_load(scratch_mtx);
        mtx_translate(-16.8f, 1.85f, -0.8f);
        mtx_turn_z((unsigned short)vblank_count << 13);
        pmg_draw_model(0x72B);
    }
    mtx_load(scratch_mtx);
    mtx_translate(5.0f, -3.3f, 0);
    pmg_draw_model(0x721);
    mtx_pop();
}
