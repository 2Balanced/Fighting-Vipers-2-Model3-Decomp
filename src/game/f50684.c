/* FUNC 0x50684 0x38 */
/* RODATA 0xA236C */
extern int player0_ptr;
extern void mot_test_place(int, int, float);

/* Window MOT_TEST, kind 0 (each alone): the place of player 0. */
void mot_test_place_0(void)
{
    mot_test_place(player0_ptr, 0x4000, -1.0f);
}
