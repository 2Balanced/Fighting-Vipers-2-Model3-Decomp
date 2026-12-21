/* FUNC 0x5061C 0x3C */
#include "skeleton.h"

extern int CROM_MOTION_COUNT;
extern int mot_test_count;
extern MotionTest mot_test_2;
extern void mot_test_clear(MotionTest *);
extern void mot_test_place_1(void);

/* Sets player 1 up for the window MOT_TEST. */
void mot_test_init_1(void)
{
    mot_test_count = CROM_MOTION_COUNT;
    mot_test_clear(&mot_test_2);
    mot_test_place_1();
}
