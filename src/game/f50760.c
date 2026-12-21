/* FUNC 0x50760 0x38 */
extern float mot_test_dist;
extern int player0_ptr;
extern void mot_test_place(float, int, int);

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 0. */
void mot_test_behind_0(void)
{
    mot_test_place(-mot_test_dist, player0_ptr, 0x4000);
}
