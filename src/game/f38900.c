/* FUNC 0x38900 0x30 */
extern void clear_layers_0_2(void);
extern unsigned int D_58FD5C;

/* Main mode TEST_INT. */
void game_disp_test_int(void)
{
    clear_layers_0_2();
    D_58FD5C |= 0x2000;
}
