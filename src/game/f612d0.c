/* FUNC 0x612D0 0x168 */
extern int D_274634, D_58FD54;
extern unsigned char D_120557;
extern unsigned short D_151200[], D_151784[], D_151BE8[], D_15204C[], D_1524B0[];
extern unsigned short D_22BFEC[], D_22C5B0[], D_22CA14[], D_22CE78[], D_22D2DC[];
extern void F_3B498(void), F_5EA98(void);
extern void F_3BC18();

void F_612D0(void)
{
    D_274634 = 1;
    switch (D_58FD54) {
    case 0x800:
        F_3B498();
        if (D_120557 == 0) {
            F_3BC18(D_151200, 0x20, 9, 8, 0);
            F_3BC18(D_151784, 0x20, 0xB, 0x18, 0);
        } else {
            F_3BC18(D_22BFEC, 0x20, 8, 8, 0);
            F_3BC18(D_22C5B0, 0x20, 0xB, 0x18, 0);
        }
        break;
    case 0x600:
        if (D_120557 == 0)
            F_3BC18(D_151BE8, 0x20, 0xB, 0x18, 0);
        else
            F_3BC18(D_22CA14, 0x20, 0xB, 0x18, 0);
        break;
    case 0x400:
        if (D_120557 == 0)
            F_3BC18(D_15204C, 0x20, 0xB, 0x18, 0);
        else
            F_3BC18(D_22CE78, 0x20, 0xB, 0x18, 0);
        break;
    case 0x200:
        if (D_120557 == 0)
            F_3BC18(D_1524B0, 0x20, 0xB, 0x18, 0);
        else
            F_3BC18(D_22D2DC, 0x20, 0xB, 0x18, 0);
        break;
    }
    if (D_58FD54 > 0x400 && D_58FD54 < 0x600)
        F_5EA98();
}
