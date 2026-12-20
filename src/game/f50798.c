/* FUNC 0x50798 0x34 */
extern int D_75120;
extern float D_274A1C;
extern void mot_test_place(int, float, int);

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 1. */
void mot_test_behind_1(void)
{
    mot_test_place(D_75120, D_274A1C, 0x4000);
}
