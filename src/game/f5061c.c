/* FUNC 0x5061C 0x3C */
#include "skeleton.h"

extern int D_FF980000;
extern int D_274A0C;
extern MotionTest D_3179F8;
extern void mot_test_clear(MotionTest *);
extern void mot_test_place_1(void);

/* Sets player 1 up for the window MOT_TEST. */
void mot_test_init_1(void)
{
    D_274A0C = D_FF980000;
    mot_test_clear(&D_3179F8);
    mot_test_place_1();
}
