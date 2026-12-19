/* FUNC 0x5D690 0x15C */
extern int *D_7511C, *D_75120;
extern int D_580E28, D_581438;
extern unsigned char D_58145A;
extern unsigned short D_15330C[];
extern void F_3BE94(short, short, short, short, short);
extern void F_3BC18(unsigned short *, short, short, short, short);

void F_5D690(void)
{
    int *p;

    p = D_7511C;
    if ((*p & 0x4000800) == 0x800) {
        F_3BE94(0x1E, 2, 0, 1, 0);
        if ((D_580E28 & 0x1F) <= 0x18)
            F_3BC18(D_15330C, 0x2E, 6, 1, 0);
        else
            F_3BE94(0x18, 2, 5, 1, 0);
    } else if (D_58145A == 1 || (D_58145A == 3 && D_581438 == 0))
        F_3BE94(0x18, 2, 5, 1, 0);
    p = D_75120;
    if ((*p & 0x4000800) == 0x800) {
        if ((D_580E28 & 0x1F) <= 0x18)
            F_3BC18(D_15330C, 0x2E, 0x23, 1, 0);
        else
            F_3BE94(0x18, 2, 0x23, 1, 0);
    } else if (D_58145A == 2 || (D_58145A == 3 && D_581438 == 0))
        F_3BE94(0x18, 2, 0x23, 1, 0);
}
