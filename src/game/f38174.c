/* FUNC 0x38174 0x10 */
extern int game_para_disp;

/* Main mode WARNING_INT: no status display. */
void game_disp_warning_int(void)
{
    game_para_disp = 0x2000;
}
