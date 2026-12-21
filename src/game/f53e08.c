/* FUNC 0x53E08 0x6C */
#include "skeleton.h"

extern int unpack_values, unpack_bones, unpack_times, unpack_counts, unpack_kinds;
extern short unpack_frames;
extern void motion_unpack_bones(int, int, int, MotionData *);

/* Unpacks the keys of b bones from number a on. */
void motion_unpack_keys(int a, int b, int c, MotionData *s)
{
    unsigned short v = *(unsigned short *)s->length;

    unpack_bones = (int)s->bones;
    unpack_counts = (int)s->counts;
    unpack_times = (int)s->times;
    unpack_kinds = (int)s->kinds;
    unpack_values = (int)s->values;
    unpack_frames = v;
    motion_unpack_bones(a, b, c, s);
}
