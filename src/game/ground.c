/* FUNC 0x6C230 0xA74 */
/* RODATA 0xB26F8 */
/* DATA 0x292440 */

/* The ground around the arena */

#include "stage.h"
#include "camera.h"
#include "book.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char stage_no, who_plays, drawing_view_2, text_layer[];
extern Ground ground_layer_1[], ground_layer_2[];
extern char ground_clip_1[], ground_clip_2[];
extern unsigned int view_angle;
extern Camera *camera_ptr;
extern float ground_corners[], test_model_x, test_model_y, test_model_z;
extern Bookkeeping bookkeep;
extern int vol0, vol1, vol2, ground_piece_no;

extern float tan_angle(int);
extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_point_to(Vec3 *, float, float, float);
extern void pmg_draw_model(int);
extern void mtx_translate(float, float, float);
extern void pmg_push_state(void);
extern void mtx_identity(void);
extern void view_set_matrix(void);
extern void view_set_priority(int);
extern void pmg_new_node(void);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_pop_state(void);

void ground_draw_visible(short *list, int (*m)[7]);
void ground_find_visible(float a, float b, int n, int (*out)[7]);

/* How deep the ground lies under the arena

   By stage. What lies around an arena is made of models in 6 by 6 squares (stage_list.s).
   ground_find_visible works out where the 7 by 7 corners of the squares are, this far below
   the floor, to find the squares that are in the picture. */

float ground_depths[27] = {0, 0.2, 0, 0.25, 0, 1.0, 1.0, 0.2, 1.0, 50.0, 0, 0, 1.0};

/* Draws what lies around the ring, the ground and what stands on it, as far as it is in view: two
   layers of 6 x 6 squares. */
void draw_ground(void)
{
    if (ground_layer_1[stage_no].size > 0.1) {
        ((void (*)(int, char *, float, float))ground_find_visible)(6, ground_clip_1,
            ground_layer_1[stage_no].size, ground_layer_1[stage_no].margin);
        ground_draw_visible((int)ground_layer_1[stage_no].models, ground_clip_1);
    }
    if (ground_layer_2[stage_no].size > 0.1) {
        ((void (*)(int, char *, float, float))ground_find_visible)(6, ground_clip_2,
            ground_layer_2[stage_no].size, ground_layer_2[stage_no].margin);
        ground_draw_visible((int)ground_layer_2[stage_no].models, ground_clip_2);
    }
}

/* Which corners of the 6 x 6 squares around the ring lie outside the view. A corner counts as in view
   up to b times the width of the picture from its middle; a is the width of all squares. */
void ground_find_visible(float a, float b, int n, int (*out)[7])
{
    Vec3 v;
    float one = 1.0f;
    float step = a / n;
    float scale = tan_angle(view_angle >> 1) * b * 2.0;
    float x, z, d, sx, sy;
    int i, j, f;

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
            x += step;
        }
        z += step;
    }
    mtx_pop();
}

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

/* Draws the pieces of the ground whose corners aren't all outside the view. */
void ground_draw_visible(short *list, int (*m)[7])
{
    int i, j, k;
    short *lp;

    k = 0;
    for (i = 0; i <= 5; i++) {
        lp = &list[k];
        for (j = 0; j <= 5; j++) {
            if ((bookkeep.debug & 0x800) || !(m[i][j] & m[i + 1][j] & m[i][j + 1] & m[i + 1][j + 1])) {
                if (*lp != -1)
                    pmg_draw_model(*lp);
            }
            k++;
            lp = &list[k];
        }
    }
}

/* Draws the pieces of the ground in view, and shows them as letters. Nothing calls it. */
void ground_draw_visible_debug(short *t, int (*m)[7], int x0, int y0)
{
    int i, j, pos;
    short *q;
    int k = 0;

    for (i = 0; i < 6; i++) {
        for (j = 0; j < 6; k++, j++) {
            pos = (i + y0) * 64 + 2;
            q = (short *)text_layer + (pos + (j + x0));
            if ((m[i][j] & m[i + 1][j] & m[i][j + 1] & m[i + 1][j + 1]) == 0) {
                *q = 0x41;
                if (t[k] != -1) {
                    pmg_draw_model(t[k]);
                    *q = 0x43;
                }
            } else {
                *q = 0x20;
            }
        }
    }
}

/* Draws all 36 pieces of the ground. */
void ground_draw_all(short *t)
{
    int i, j, k = 0;

    for (i = 0; i < 6; i++)
        for (j = 0; j < 6; j++, k++)
            if (t[k] != -1)
                pmg_draw_model(t[k]);
}

/* Shows the corners of the squares around the ring, 7 x 7 of them, s / n apart, each with the three
   axes (model 0x12D4). Nothing calls it. */
void ground_draw_grid(int n, float s)
{
    float x, z, d;
    int i, j;

    d = s / n;
    z = -s / 2;
    for (i = 0; i <= 6; i++) {
        x = -s / 2;
        for (j = 0; j <= 6; j++) {
            mtx_push();
            mtx_translate(x, 0.0f, z);
            pmg_draw_model(0x12D4);
            mtx_pop();
            x += d;
        }
        z += d;
    }
}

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
