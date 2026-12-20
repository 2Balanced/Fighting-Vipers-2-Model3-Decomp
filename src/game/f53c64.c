/* FUNC 0x53C64 0x64 */
#include "skeleton.h"

extern int D_580D10, D_580CF8;
extern MotionData D_FF980008[];
extern void motion_unpack_keys(int, int, int, MotionData *);

/* Unpacks the keys of motion n for a moving object. */
void object_unpack_motion(Object *o, unsigned short n)
{
    MotionData *e;

    o->used = 0;
    D_580D10 = &o->used;
    D_580CF8 = (int)o->keys;
    e = D_FF980008;
    motion_unpack_keys(0, 4, (int)o->nodes, &e[n - 1]);
}
