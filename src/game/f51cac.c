/* FUNC 0x51CAC 0xDC */
/* RODATA 0xA24C8 */
#include "skeleton.h"

extern float curve_value(Key *p, int n, float x);
extern void mtx_turn_z(int);
extern void mtx_turn_y(int);
extern void mtx_turn_x(int);

/* Takes a bone's three angles from its curves at time t and turns the matrix by them. */
void bone_turn(Node *k, float t)
{
    int v;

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
