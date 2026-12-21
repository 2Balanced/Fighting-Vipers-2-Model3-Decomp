/* FUNC 0x6C570 0x2A8 */
/* RODATA 0xB2718 */
#include "camera.h"

extern unsigned int view_angle;
extern Camera *camera_ptr;
extern unsigned char who_plays, drawing_view_2, stage_no;
extern float ground_depths[];
extern float ground_corners[];
extern unsigned char text_layer[];
extern float tan_angle(int);
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_point_to(Vec3 *, float, float, float);

/* Finds the corners of the ground that are in view, and shows them as letters. Nothing calls it. */
void ground_find_visible_debug(float a, int n, int x0, int y0, int (*out)[7])
{
    Vec3 v;
    float one = 1.0f;
    float step = a / n;
    float scale = tan_angle(view_angle >> 1);
    float x, z, d, sx, sy;
    int i, j, f, pos;

    mtx_push();
    mtx_load(camera_ptr->view);
    if (who_plays == 3 && camera_ptr->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(camera_ptr->view2);
    z = -a / 2.0f;
    for (i = 0; i < 7; i++) {
        x = -a / 2.0f;
        for (j = 0; j < 7; j++) {
            mtx_point_to(&v, x, -ground_depths[stage_no], z);
            d = v.z;
            sx = -v.x / (d * scale);
            sy = -v.y / (d * scale);
            ground_corners[(i * 7 + j) * 2] = sx;
            ground_corners[(i * 7 + j) * 2 + 1] = sy;
            f = 0;
            if (d > 0.0f)
                f = 0x1F;
            if (sx < -one)
                f |= 1;
            if (one < sx)
                f |= 2;
            out[i][j] = f;
            pos = (i + y0) * 64 + 2;
            ((short *)text_layer)[pos + (j + x0)] = f == 0 ? 0x41 : 0x20;
            x += step;
        }
        z += step;
    }
    mtx_pop();
}
