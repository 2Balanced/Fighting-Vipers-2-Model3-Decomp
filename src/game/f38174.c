/* FUNC 0x38174 0x10 */
extern int D_58FD5C;

/* Main mode WARNING_INT: no status display. */
void game_disp_warning_int(void)
{
    D_58FD5C = 0x2000;
}
