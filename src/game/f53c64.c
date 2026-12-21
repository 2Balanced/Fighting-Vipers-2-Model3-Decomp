/* FUNC 0x53C64 0x64 */
#include "skeleton.h"

extern int key_pool_used, key_pool;
extern MotionData CROM_MOTIONS[];
extern void motion_unpack_keys(int, int, int, MotionData *);

/* Unpacks the keys of motion n for a moving object. */
void object_unpack_motion(Object *o, unsigned short n)
{
    MotionData *e;

    o->used = 0;
    key_pool_used = &o->used;
    key_pool = (int)o->keys;
    e = CROM_MOTIONS;
    motion_unpack_keys(0, 4, (int)o->nodes, &e[n - 1]);
}
