/* FUNC 0x38518 0x220 */
typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
} P;

extern P *D_7515C;
extern int D_58FD5C, D_274634;
extern unsigned char D_58FD99, D_293A9C, D_279653, D_581452;
extern void F_3B498(void), F_3B534(void), F_3B5E4(void), F_389A0(void);

void F_38518(void)
{
    if (D_7515C->bE2 == 3)
        D_58FD5C |= 0x4000;
    else
        D_58FD5C &= ~0x4000;
    switch (D_58FD99) {
    case 0:
    case 1:
        D_293A9C = 7;
        D_274634 = 1;
        D_58FD5C |= 0x2000;
        return;
    case 6:
        D_279653 = 0;
    case 4:
        D_293A9C = 7;
        D_274634 = 1;
        return;
    case 8:
        F_3B5E4();
        F_3B534();
        D_58FD5C &= ~0x2000;
        D_58FD5C |= 0x400;
        break;
    case 9:
        F_3B5E4();
        D_58FD5C = 0x41F;
        break;
    case 11:
        F_3B498();
        D_58FD5C |= 0x20;
        D_58FD5C &= ~0x400;
        break;
    case 13:
        F_3B498();
        if (D_581452 == 3) {
            D_293A9C = 5;
            D_58FD5C = 0;
        } else {
            D_293A9C = 3;
            D_58FD5C |= 0x100;
        }
        return;
    case 15:
        F_3B498();
        D_58FD5C = 0x200;
        return;
    case 17:
        F_3B498();
        D_58FD5C = 0x80;
        D_293A9C = 8;
        return;
    case 19:
        F_3B498();
        D_58FD5C &= ~0x280;
        D_58FD5C |= 0x2000;
        return;
    }
    F_389A0();
}
