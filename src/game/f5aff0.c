/* FUNC 0x5AFF0 0x6C */
extern char D_19F0E0[];
extern unsigned char D_580D7C;
extern void F_3BC18(char *, int, int, int, int);
extern void F_3BA30(int, int, int, int);

void F_5AFF0(void)
{
    F_3BC18(D_19F0E0, 0x26, 0, 0, 2);
    if (D_580D7C == 0)
        F_3BA30(0x9e, 0x33, 0x29, 0);
    else
        F_3BA30(0x9e, 0x33, 0x24, 0);
}
