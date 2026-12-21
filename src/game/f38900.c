/* FUNC 0x38900 0x30 */
extern void clear_layers_0_2(void);
extern unsigned int game_para_disp;

/* Main mode TEST_INT. */
void game_disp_test_int(void)
{
    clear_layers_0_2();
    game_para_disp |= 0x2000;
}
