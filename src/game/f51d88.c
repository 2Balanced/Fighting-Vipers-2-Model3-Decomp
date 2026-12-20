/* FUNC 0x51D88 0x138 */
/* RODATA 0xA24D0 */
#include "skeleton.h"

extern float curve_value(Key *, int, float);
extern void mtx_translate(float, float, float);
extern void mtx_turn_z(int);
extern void mtx_turn_y(int);
extern void mtx_turn_x(int);

/* Takes a bone's place and its three angles from its curves at time t and moves and turns the
   matrix. */
void bone_move_turn(Node *k, float t)
{
    float a, b, c;
    int v;

    a = curve_value(k->keys[0], k->nKeys[0], t);
    k->pos.x = a;
    b = curve_value(k->keys[1], k->nKeys[1], t);
    k->pos.y = b;
    c = curve_value(k->keys[2], k->nKeys[2], t);
    k->pos.z = c;
    mtx_translate(a, b, c);

    v = curve_value(k->keys[5], k->nKeys[5], t) * 10430.378851790503;
    k->zang = v;
    mtx_turn_z(v);

    v = curve_value(k->keys[4], k->nKeys[4], t) * 10430.378851790503;
    k->yang = v;
    mtx_turn_y(v);

    v = curve_value(k->keys[3], k->nKeys[3], t) * 10430.378851790503;
    k->xang = v;
    mtx_turn_x(v);
}
