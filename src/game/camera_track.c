/* FUNC 0x6BA9C 0x5B0 */
/* RODATA 0xB25F0 */

/* The camera's path along keys */

#include "camera.h"
#include "scene.h"
#include "skeleton.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Camera *camera_ptr;

extern float curve_value(Key *p, int n, float x);

float curve_value_linear(Key *p, int n, float x);
float curve_line(Key *k, float t);
float curve_pick_linear(Key *p, int sel, float x);

/* Place, aim, angle of view and roll of the camera at one frame of a track, with curves between the
   keys. */
void camera_track_smooth(Track *t, short frame)
{
    float pos[3], at[3];
    float x, k;
    int a, b;
    Camera *c;

    x = (float)frame / 30.0;
    k = 0.1f;
    pos[0] = curve_value(t[0].keys, *t[0].count, x);
    pos[1] = curve_value(t[1].keys, *t[1].count, x);
    pos[2] = curve_value(t[2].keys, *t[2].count, x);
    at[0] = curve_value(t[3].keys, *t[3].count, x);
    at[1] = curve_value(t[4].keys, *t[4].count, x);
    at[2] = curve_value(t[5].keys, *t[5].count, x);
    a = curve_value_linear(t[6].keys, *t[6].count, x) * 65536.0f / 360.0;
    b = curve_value_linear(t[7].keys, *t[7].count, x) * 65536.0f / 360.0;
    c = camera_ptr;
    c->track_pos.x = pos[0] * k;
    c->track_pos.y = pos[1] * k;
    c->track_pos.z = pos[2] * k;
    c->track_at.x = at[0] * k;
    c->track_at.y = at[1] * k;
    c->track_at.z = at[2] * k;
    c->track_view_ang = a;
    c->track_zang = b;
}

/* Place, aim, angle of view and roll of the camera at one frame of a track, with straight lines
   between the keys. */
void camera_track_linear(Track *t, short frame)
{
    float pos[3], at[3];
    float x, k;
    int a, b;
    Camera *c;

    x = (float)frame / 30.0;
    k = 0.1f;
    pos[0] = curve_value_linear(t[0].keys, *t[0].count, x);
    pos[1] = curve_value_linear(t[1].keys, *t[1].count, x);
    pos[2] = curve_value_linear(t[2].keys, *t[2].count, x);
    at[0] = curve_value_linear(t[3].keys, *t[3].count, x);
    at[1] = curve_value_linear(t[4].keys, *t[4].count, x);
    at[2] = curve_value_linear(t[5].keys, *t[5].count, x);
    a = curve_value_linear(t[6].keys, *t[6].count, x) * 65536.0f / 360.0;
    b = curve_value_linear(t[7].keys, *t[7].count, x) * 65536.0f / 360.0;
    c = camera_ptr;
    c->track_pos.x = pos[0] * k;
    c->track_pos.y = pos[1] * k;
    c->track_pos.z = pos[2] * k;
    c->track_at.x = at[0] * k;
    c->track_at.y = at[1] * k;
    c->track_at.z = at[2] * k;
    c->track_view_ang = a;
    c->track_zang = b;
}

/* The value of a curve at a time, with straight lines between the keys. */
float curve_value_linear(Key *p, int n, float t)
{
    int i, result;

    if (p == 0)
        return 0.0f;
    result = 3;
    for (i = 0; i < n; i++, p++) {
        if (p->t > t) {
            if (!i)
                result = 1;
            else
                result = 2;
            break;
        }
    }
    return ((float (*)(Key *, int))curve_pick_linear)(p, result);
}

/* The value of a curve before its first key (mode 1), after its last one (3), or between two on a
   straight line (2). */
float curve_pick_linear(Key *p, int sel, float x)
{
    float r = 0.0f;

    switch (sel) {
    case 3:
        p--;
    case 1:
        r = p->v;
        break;
    case 2:
        r = ((float (*)(float))curve_line)(x);
        break;
    }
    return r;
}

/* Linear interpolation at t between the key before k and k (the Key of
   curve_hermite). */
float curve_line(Key *k, float t)
{
    float xs[2], ws[2];
    float s, d;

    xs[1] = k->t;
    ws[1] = k->v;
    k--;
    xs[0] = k->t;
    ws[0] = k->v;
    d = xs[1] - xs[0];
    s = (t - xs[0]) / d;
    return (ws[1] - ws[0]) * s + ws[0];
}
