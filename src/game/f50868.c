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

extern Player *player0_ptr, *player1_ptr;
extern int mot_test_sync;
extern MotionTest mot_test_1, mot_test_2;
extern void mot_test_step_player(MotionTest *, MotionTest *, void (*)(void));

extern void mot_test_place_0();
extern void mot_test_place_1();
extern void mot_test_face_0();
extern void mot_test_face_1();
extern void mot_test_behind_0();
extern void mot_test_behind_1();

/* What the two players do, by mot_test_sync: a routine for each. */
Roles mot_test_roles[] = {
    {mot_test_place_0, mot_test_place_1},
    {mot_test_face_0, mot_test_face_1},
    {mot_test_behind_0, mot_test_behind_1},
};

/* One frame of the window MOT_TEST. */
void mot_test_step(void)
{
    int idx;
    void (*val0)(void), (*val1)(void);

    cur = player0_ptr;
    g = player0_ptr;
    g2 = player1_ptr;

    idx = mot_test_sync;
    val0 = mot_test_roles[idx].p1;
    val1 = mot_test_roles[idx].p2;

    mot_test_step_player(&mot_test_1, &mot_test_2, val0);

    cur = player1_ptr;
    g = player1_ptr;
    g2 = player0_ptr;

    mot_test_step_player(&mot_test_2, &mot_test_1, val1);

    g = player0_ptr;
    g2 = player1_ptr;
}
