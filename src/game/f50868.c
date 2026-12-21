/* FUNC 0x50868 0xC0 */
/* DATA 0x274A78 */
#include "player.h"
#include "skeleton.h"

typedef struct {
    void (*p1)(void);                   /* 0x0 */
    void (*p2)(void);                   /* 0x4 */
} Roles;                                /* 0x8 */

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern int D_274A14;
extern MotionTest mot_test_1, mot_test_2;
extern void mot_test_step_player(MotionTest *, MotionTest *, void (*)(void));

extern void mot_test_place_0();
extern void mot_test_place_1();
extern void mot_test_face_0();
extern void mot_test_face_1();
extern void mot_test_behind_0();
extern void mot_test_behind_1();

/* What the two players do, by D_274A14: a routine for each. */
Roles D_274A78[] = {
    {mot_test_place_0, mot_test_place_1},
    {mot_test_face_0, mot_test_face_1},
    {mot_test_behind_0, mot_test_behind_1},
};

/* One frame of the window MOT_TEST. */
void mot_test_step(void)
{
    int idx;
    void (*val0)(void), (*val1)(void);

    cur = D_7511C;
    g = D_7511C;
    g2 = D_75120;

    idx = D_274A14;
    val0 = D_274A78[idx].p1;
    val1 = D_274A78[idx].p2;

    mot_test_step_player(&mot_test_1, &mot_test_2, val0);

    cur = D_75120;
    g = D_75120;
    g2 = D_7511C;

    mot_test_step_player(&mot_test_2, &mot_test_1, val1);

    g = D_7511C;
    g2 = D_75120;
}
