/* FUNC 0x53E08 0x6C */
#include "skeleton.h"

extern int D_580CF4, D_580CFC, D_580D00, D_580D08, D_580D0C;
extern short D_580D04;
extern void motion_unpack_bones(int, int, int, MotionData *);

/* Unpacks the keys of b bones from number a on. */
void motion_unpack_keys(int a, int b, int c, MotionData *s)
{
    unsigned short v = *(unsigned short *)s->length;

    D_580CFC = (int)s->bones;
    D_580D08 = (int)s->counts;
    D_580D00 = (int)s->times;
    D_580D0C = (int)s->kinds;
    D_580CF4 = (int)s->values;
    D_580D04 = v;
    motion_unpack_bones(a, b, c, s);
}
