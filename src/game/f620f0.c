/* FUNC 0x620F0 0x54 */
/* RODATA 0xB1868 */
extern int D_580E28;
extern void F_3C384(char *, int, int, int);

void F_620F0(void)
{
    if ((D_580E28 & 0x1F) <= 0x18)
        F_3C384("PRESS START BUTTON", 13, 42, 3);
    else
        F_3C384("                  ", 13, 42, 3);
}
