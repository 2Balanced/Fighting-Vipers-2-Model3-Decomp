/* FUNC 0x50798 0x34 */
extern int player1_ptr;
extern float mot_test_dist;
extern void mot_test_place(int, float, int);

/* Window MOT_TEST, kind 2 (one behind the other): the place of player 1. */
void mot_test_behind_1(void)
{
    mot_test_place(player1_ptr, mot_test_dist, 0x4000);
}
