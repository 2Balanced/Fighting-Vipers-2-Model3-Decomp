/* FUNC 0x38824 0x14 */
extern unsigned int game_para_disp;

/* Main mode ENDING_INT. */
void game_disp_ending_int(void)
{
    game_para_disp |= 0x2000;
}
