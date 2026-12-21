/* FUNC 0x647A0 0x510 */
/* RODATA 0xB1CB8 */
/* DATA 0x2797BC */
#include "camera.h"
#include "coli.h"

extern const float arena_wall_scale[];
extern const int wall_inside_bits[], corner_seen_bits[], corner_open_bits[], wall_broken_bits[],
    wall_broken_bits_coli[], wall_outside_bits[], wall_break_bits[];
extern unsigned char stage_no, who_plays, drawing_view_2, all_walls_shown;
extern int arena_view_bits;
extern float arena_scale, stage_x, cage_height, wall_view_margin;
extern Camera *camera_ptr;
extern Coli *coli_ptr;
extern void mtx_push(void), mtx_pop(void), arena_show_all_walls(void);
extern void mtx_load(float *);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern void points_outside_view(int, float *, unsigned char *);

/* The eight corners of a box, seen from the middle of its floor. */
float box_corners[] = {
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
    Camera *cam = camera_ptr;
    float cx, cz, x, z;
    unsigned int i;

    arena_view_bits = 0;
    arena_scale = stage_x / 6.0;
    cx = cam->pos.x;
    cz = cam->pos.z;
    mtx_push();
    if (who_plays == 3 && camera_ptr->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(camera_ptr->view2);
    else
        mtx_load(cam->view);
    mtx_vec_to(&d, 0, 0, -1.0f);
    for (i = 0; i < 8; i++) {
        p[i * 3] = box_corners[i * 3] * stage_x;
        p[i * 3 + 1] = box_corners[i * 3 + 1] * cage_height;
        p[i * 3 + 2] = box_corners[i * 3 + 2] * stage_x;
    }
    points_outside_view(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        z = arena_scale * v[i][1] * arena_wall_scale[stage_no] - cz;
        z += wall_view_margin;
        x = arena_scale * v[i][0] * arena_wall_scale[stage_no] - cx;
        x += wall_view_margin;
        if (x * v[i][0] + z * v[i][1] > 0.0f
            && (out[idx[i][0]] & out[idx[i][1]] & out[idx[i][2]] & out[idx[i][3]]) == 0) {
            arena_view_bits |= wall_inside_bits[i];
            arena_view_bits &= ~wall_outside_bits[i];
        } else {
            arena_view_bits &= ~wall_inside_bits[i];
            arena_view_bits |= wall_outside_bits[i];
        }
    }
    for (i = 0; i < 4; i++) {
        if (coli_ptr->wall_break & wall_break_bits[i])
            arena_view_bits |= wall_broken_bits_coli[i];
    }
    arena_show_all_walls();
    if (all_walls_shown == 0) {
        for (i = 0; i < 4; i++) {
            x = p[i * 3] - wall_view_margin - cx;
            z = p[i * 3 + 2] - wall_view_margin - cz;
            if (x * p[i * 3] + z * p[i * 3 + 2] > 0.0f && (out[i] & out[i + 4]) == 0)
                arena_view_bits |= corner_seen_bits[i];
        }
    } else {
        for (i = 0; i < 4; i++)
            arena_view_bits |= corner_seen_bits[i];
    }
    for (i = 0; i < 4; i++) {
        if ((arena_view_bits & wall_broken_bits[i]) && (arena_view_bits & wall_broken_bits[i + 1])) {
            arena_view_bits &= ~corner_seen_bits[i];
            arena_view_bits |= corner_open_bits[i];
        }
    }
}
