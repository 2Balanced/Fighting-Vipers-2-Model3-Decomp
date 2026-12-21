/* FUNC 0x6BCDC 0x240 */
/* RODATA 0xB2610 */
#include "camera.h"
#include "scene.h"

extern Camera *camera_ptr;
extern float curve_value_linear(Key *p, int n, float x);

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
