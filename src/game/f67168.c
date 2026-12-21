/* FUNC 0x67168 0x41C */
/* RODATA 0xB2008 */
#include "camera.h"
#include "stage.h"

/* One source file in the original, so the constants share one .rodata pool: the double 1.5 of
   points_outside_view sits 8-aligned from 0xB2008, after demo_draw_far_lights's table and
   10.0f. */

extern int vblank_count;
extern char models_to_send[];
extern Camera *camera_ptr;
extern unsigned char who_plays, drawing_view_2;
extern float scratch_mtx[12];
extern Vec3 tower_view_boxes[9][8];
extern unsigned int view_angle;
extern float view_window_left, view_window_top, view_window_right, view_window_bottom;

extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_store(float *);
extern void mtx_mul(float *);
extern void mtx_scale(float, float, float);
extern void mtx_translate(float, float, float);
extern double tan_angle(int);
extern void mtx_turn_y(int);
extern void mtx_turn_z(int);
extern void mtx_point_to(Vec3 *, float, float, float);
extern void pmg_draw_model(int);
extern int send_models();
extern void draw_model_if_visible(int, Vec3 *);
extern void points_outside_view(int, Vec3 *, unsigned char *);

/* Four searchlights far away in the film of the attract mode: beams that lean over and turn. */
void demo_draw_far_lights(void)
{
    FarSearchlight arr[4] = {
        { 919.8f, 34.9f, 2813.6f, 0, 2459 },
        { 858.3f, 31.2f, 2800.9f, 16384, 2459 },
        { 762.5f, 31.2f, 2834.0f, 32768, 2459 },
        { 792.1f, 34.9f, 2920.1f, 49152, 2459 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(arr[i].x, arr[i].y, arr[i].z);
        mtx_scale(10.0f, 10.0f, 10.0f);
        mtx_turn_y(arr[i].yang + ((unsigned short)vblank_count << 7));
        mtx_turn_z(0x2000);
        pmg_draw_model(arr[i].model);
        mtx_pop();
    }
}

/* Sends the models of the list models_to_send to the memory of the graphics
   board. */
int send_listed_models(void)
{
    int r;

    r = send_models(models_to_send);
    return r;
}

/* Draws nine models of the stage, each if its box (eight corners in tower_view_boxes) is
   in view. */
void tower_draw_parts(void)
{
    Camera *o;

    mtx_store(scratch_mtx);
    o = camera_ptr;
    mtx_push();
    if (who_plays == 3 && o->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(o->view2);
    else
        mtx_load(o->view);
    mtx_mul(scratch_mtx);
    draw_model_if_visible(0x65A, tower_view_boxes[0]);
    draw_model_if_visible(0x654, tower_view_boxes[1]);
    draw_model_if_visible(0x657, tower_view_boxes[2]);
    draw_model_if_visible(0x64F, tower_view_boxes[3]);
    draw_model_if_visible(0x651, tower_view_boxes[4]);
    draw_model_if_visible(0x659, tower_view_boxes[5]);
    draw_model_if_visible(0x653, tower_view_boxes[6]);
    draw_model_if_visible(0x656, tower_view_boxes[7]);
    draw_model_if_visible(0x64E, tower_view_boxes[8]);
    mtx_pop();
}

/* Draws model a unless all eight corners of its box at b lie beyond one edge of the view.
   v is an unsigned char: as an int the `and` takes its operands the other way round. The
   declaration inside the function hides the prototype: the original clears cr1 before this call
   (no prototype in scope) but not before demo_draw_far_lights's. */
void draw_model_if_visible(int a, Vec3 *b)
{
    extern void pmg_draw_model();
    unsigned char buf[8];
    int i;
    unsigned char v;

    points_outside_view(8, b, buf);
    v = 0xff;
    for (i = 0; i < 8; i++)
        v = buf[i] & v;
    if (v == 0) {
        mtx_push();
        mtx_load(scratch_mtx);
        pmg_draw_model(a);
        mtx_pop();
    }
}

/* Writes for each of the n points at v which edges of the view it lies beyond. */
void points_outside_view(int n, Vec3 *v, unsigned char *out)
{
    Vec3 p;
    float w;
    float h = (view_window_bottom - view_window_top) / (view_window_right - view_window_left);
    float k = tan_angle(view_angle >> 1) * 1.5;
    float x, y, z;
    int i;
    unsigned char c;

    w = 1.0f;
    for (i = 0; i < n; i++) {
        mtx_point_to(&p, v->x, v->y, v->z);
        v++;
        z = p.z;
        x = -p.x / (z * k);
        y = -p.y / (z * k);
        c = 0;
        if (z > 0)
            c = 0x1F;
        if (x < -w)
            c |= 1;
        if (w < x)
            c |= 2;
        if (y < -h)
            c |= 8;
        if (h < y)
            c |= 4;
        *out++ = c;
    }
}
