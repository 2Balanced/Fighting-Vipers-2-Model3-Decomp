/* FUNC 0x6C570 0x2A8 */
/* RODATA 0xB2718 */
#include "camera.h"

extern unsigned int D_5810D8;
extern Camera *D_7515C;
extern unsigned char D_58145A, D_581895, D_58FD9F;
extern float D_292440[];
extern Vec2 D_483310[];
extern Vec2 D_483314[];
extern unsigned char D_30EDCC[];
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
    float scale = tan_angle(D_5810D8 >> 1);
    float x, z, d, sx, sy;
    int i, j, f, pos;

    mtx_push();
    mtx_load(D_7515C->view);
    if (D_58145A == 3 && D_7515C->cam_mode == 3 && D_581895 != 0)
        mtx_load(D_7515C->view2);
    z = -a / 2.0f;
    for (i = 0; i < 7; i++) {
        x = -a / 2.0f;
        for (j = 0; j < 7; j++) {
            mtx_point_to(&v, x, -D_292440[D_58FD9F], z);
            d = v.z;
            sx = -v.x / (d * scale);
            sy = -v.y / (d * scale);
            D_483310[i * 7 + j].x = sx;
            D_483314[i * 7 + j].x = sy;
            f = 0;
            if (d > 0.0f)
                f = 0x1F;
            if (sx < -one)
                f |= 1;
            if (one < sx)
                f |= 2;
            out[i][j] = f;
            pos = (i + y0) * 64 + 2;
            ((short *)D_30EDCC)[pos + (j + x0)] = f == 0 ? 0x41 : 0x20;
            x += step;
        }
        z += step;
    }
    mtx_pop();
}
