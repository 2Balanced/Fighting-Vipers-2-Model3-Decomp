/* FUNC 0x505E0 0x3C */
#include "skeleton.h"

extern int CROM_MOTION_COUNT;
extern int mot_test_count;
extern MotionTest mot_test_1;
extern void mot_test_clear(MotionTest *);
extern void mot_test_place_0(void);

/* Sets player 0 up for the window MOT_TEST. */
void mot_test_init_0(void)
{
    mot_test_count = CROM_MOTION_COUNT;
    mot_test_clear(&mot_test_1);
    mot_test_place_0();
}
