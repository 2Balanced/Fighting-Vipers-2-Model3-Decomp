/* FUNC 0x38824 0x14 */
extern unsigned int D_58FD5C;

/* Main mode ENDING_INT. */
void game_disp_ending_int(void)
{
    D_58FD5C |= 0x2000;
}
