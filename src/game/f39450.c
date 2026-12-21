/* FUNC 0x39450 0x58 */
extern unsigned int debug_switches;
extern unsigned char board_switches;
extern int D_274378, D_27437C;

/* Notes whether the debug windows take keys (bit of debug_switches) and whether they show (two
   switches of the board). */
void windows_check_switches(void)
{
    if (debug_switches & 0x20000000)
        D_274378 = 1;
    else
        D_274378 = 0;
    if ((board_switches & 0xC0) == 0xC0)
        D_27437C = 1;
    else
        D_27437C = 0;
}
