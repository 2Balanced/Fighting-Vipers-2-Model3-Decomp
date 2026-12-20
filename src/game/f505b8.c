/* FUNC 0x505B8 0x28 */
extern void foe_info_reset(void);
extern void mot_test_init_0(void);
extern void mot_test_init_1(void);

/* Opens the window MOT_TEST: places both fighters and gives them the last motion of the list. */
void mot_test_open(void)
{
    foe_info_reset();
    mot_test_init_0();
    mot_test_init_1();
}
