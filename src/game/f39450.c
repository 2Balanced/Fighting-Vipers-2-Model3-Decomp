/* FUNC 0x39450 0x58 */
extern unsigned int debug_switches;
extern unsigned char board_switches;
extern int windows_active, windows_visible;

/* Notes whether the debug windows take keys (bit of debug_switches) and whether they show (two
   switches of the board). */
void windows_check_switches(void)
{
    if (debug_switches & 0x20000000)
        windows_active = 1;
    else
        windows_active = 0;
    if ((board_switches & 0xC0) == 0xC0)
        windows_visible = 1;
    else
        windows_visible = 0;
}
