/* FUNC 0x506F4 0x38 */
extern float mot_test_dist;
extern int player0_ptr;
extern int mot_test_place(float, int, int);

/* Window MOT_TEST, kind 1 (face to face): the place of player 0. */
void mot_test_face_0(void)
{
    mot_test_place(-mot_test_dist, player0_ptr, 0x4000);
}
