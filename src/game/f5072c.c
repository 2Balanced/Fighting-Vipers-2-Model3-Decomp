/* FUNC 0x5072C 0x34 */
extern void *player1_ptr;
extern float mot_test_dist;
extern void mot_test_place(void *, float, int);

/* Window MOT_TEST, kind 1 (face to face): the place of player 1. */
void mot_test_face_1(void)
{
    mot_test_place(player1_ptr, mot_test_dist, -0x4000);
}
