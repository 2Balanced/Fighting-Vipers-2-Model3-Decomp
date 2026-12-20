/* FUNC 0x50658 0x2C */
/* RODATA 0xA2368 */
#include "skeleton.h"

extern int D_FF980000;

/* Sets the window MOT_TEST back for one fighter: the last motion of the list, from its first frame. */
void mot_test_clear(MotionTest *p)
{
    p->frame = 1.0f;
    p->motion = D_FF980000;
    p->last = 0;
    p->length = 0;
}
