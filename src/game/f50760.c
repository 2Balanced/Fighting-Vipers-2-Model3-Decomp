/* FUNC 0x50760 0x38 */
extern float D_274A1C;
extern int D_7511C;
extern void mot_test_place(float, int, int);

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 0. */
void mot_test_behind_0(void)
{
    mot_test_place(-D_274A1C, D_7511C, 0x4000);
}
