/* FUNC 0x39450 0x58 */
extern unsigned int D_591D14;
extern unsigned char D_580F00;
extern int D_274378, D_27437C;

/* Notes whether the debug windows take keys (bit of D_591D14) and whether they show (two switches
   of the board). */
void windows_check_switches(void)
{
    if (D_591D14 & 0x20000000)
        D_274378 = 1;
    else
        D_274378 = 0;
    if ((D_580F00 & 0xC0) == 0xC0)
        D_27437C = 1;
    else
        D_27437C = 0;
}
