/* FUNC 0x506BC 0x38 */
/* RODATA 0xA2370 */
extern int player1_ptr;
extern void mot_test_place(int, int, float);

/* Window MOT_TEST, kind 0 (each alone): the place of player 1. */
void mot_test_place_1(void)
{
    mot_test_place(player1_ptr, -16384, 1.0f);
}
