/* FUNC 0x50658 0x2C */
/* RODATA 0xA2368 */
#include "skeleton.h"

extern int CROM_MOTION_COUNT;

/* Sets the window MOT_TEST back for one fighter: the last motion of the list, from its first frame. */
void mot_test_clear(MotionTest *p)
{
    p->frame = 1.0f;
    p->motion = CROM_MOTION_COUNT;
    p->last = 0;
    p->length = 0;
}
