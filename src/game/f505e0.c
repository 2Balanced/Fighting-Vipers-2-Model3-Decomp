/* FUNC 0x505E0 0x3C */
#include "skeleton.h"

extern int D_FF980000;
extern int D_274A0C;
extern MotionTest D_3179EC;
extern void mot_test_clear(MotionTest *);
extern void mot_test_place_0(void);

/* Sets player 0 up for the window MOT_TEST. */
void mot_test_init_0(void)
{
    D_274A0C = D_FF980000;
    mot_test_clear(&D_3179EC);
    mot_test_place_0();
}
