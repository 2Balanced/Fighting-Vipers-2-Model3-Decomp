/* FUNC 0x647A0 0x510 */
/* RODATA 0xB1CB8 */
/* DATA 0x2797BC */
#include "camera.h"
#include "coli.h"

extern const float D_B1BB4[];
extern const int D_B1C20[], D_B1C34[], D_B1C48[], D_B1C5C[], D_B1C70[], D_B1C84[], D_B1C98[];
extern unsigned char stage_no, who_plays, drawing_view_2, D_2797A8;
extern int arena_view_bits;
extern float arena_scale, stage_x, cage_height, D_2797A4;
extern Camera *D_7515C;
extern Coli *D_75124;
extern void mtx_push(void), mtx_pop(void), arena_show_all_walls(void);
extern void mtx_load(float *);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern void points_outside_view(int, float *, unsigned char *);

/* The eight corners of a box, seen from the middle of its floor. */
float D_2797BC[] = {
    -1.0, 0, -1.0, -1.0, 0, 1.0, 1.0, 0, 1.0, 1.0, 0, -1.0, -1.0, 1.0, -1.0, -1.0, 1.0, 1.0,
    1.0, 1.0, 1.0, 1.0, 1.0, -1.0,
};

/* Works out which walls and corners of the arena the camera sees, from which side, and which walls
   are broken, into arena_view_bits. idx has the four corners of each wall, but the last one of the
   third wall should be 6: a slip of the original. */
void arena_find_visible_walls(void)
{
    float v[4][2] = { { 0, -6.0f }, { -6.0f, 0 }, { 0, 6.0f }, { 6.0f, 0 } };
    Vec3 d;
    float p[24];
    unsigned char idx[4][4] = { { 0, 3, 7, 4 }, { 1, 0, 4, 5 }, { 2, 1, 5, 4 }, { 3, 2, 6, 7 } };
    unsigned char out[8];
    Camera *cam = D_7515C;
    float cx, cz, x, z;
    unsigned int i;

    arena_view_bits = 0;
    arena_scale = stage_x / 6.0;
    cx = cam->pos.x;
    cz = cam->pos.z;
    mtx_push();
    if (who_plays == 3 && D_7515C->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(D_7515C->view2);
    else
        mtx_load(cam->view);
    mtx_vec_to(&d, 0, 0, -1.0f);
    for (i = 0; i < 8; i++) {
        p[i * 3] = D_2797BC[i * 3] * stage_x;
        p[i * 3 + 1] = D_2797BC[i * 3 + 1] * cage_height;
        p[i * 3 + 2] = D_2797BC[i * 3 + 2] * stage_x;
    }
    points_outside_view(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        z = arena_scale * v[i][1] * D_B1BB4[stage_no] - cz;
        z += D_2797A4;
        x = arena_scale * v[i][0] * D_B1BB4[stage_no] - cx;
        x += D_2797A4;
        if (x * v[i][0] + z * v[i][1] > 0.0f
            && (out[idx[i][0]] & out[idx[i][1]] & out[idx[i][2]] & out[idx[i][3]]) == 0) {
            arena_view_bits |= D_B1C20[i];
            arena_view_bits &= ~D_B1C84[i];
        } else {
            arena_view_bits &= ~D_B1C20[i];
            arena_view_bits |= D_B1C84[i];
        }
    }
    for (i = 0; i < 4; i++) {
        if (D_75124->wall_break & D_B1C98[i])
            arena_view_bits |= D_B1C70[i];
    }
    arena_show_all_walls();
    if (D_2797A8 == 0) {
        for (i = 0; i < 4; i++) {
            x = p[i * 3] - D_2797A4 - cx;
            z = p[i * 3 + 2] - D_2797A4 - cz;
            if (x * p[i * 3] + z * p[i * 3 + 2] > 0.0f && (out[i] & out[i + 4]) == 0)
                arena_view_bits |= D_B1C34[i];
        }
    } else {
        for (i = 0; i < 4; i++)
            arena_view_bits |= D_B1C34[i];
    }
    for (i = 0; i < 4; i++) {
        if ((arena_view_bits & D_B1C5C[i]) && (arena_view_bits & D_B1C5C[i + 1])) {
            arena_view_bits &= ~D_B1C34[i];
            arena_view_bits |= D_B1C48[i];
        }
    }
}
