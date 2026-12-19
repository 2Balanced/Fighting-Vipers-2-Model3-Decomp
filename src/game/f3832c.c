/* FUNC 0x3832C 0xE4 */
extern void F_3B5E4(void), F_5B350(void), F_3B498(void), F_5AFF0(void);
extern void F_5D660(void), F_3B534(void), F_60DB8(void), F_60E8C(void), F_5C050(void);
extern unsigned char D_58FD99, D_293A9C, D_279653;
extern int D_274654;

void F_3832C(void)
{
    switch (D_58FD99) {
    case 0:
        F_3B5E4();
        break;
    case 2:
        F_3B5E4();
        F_5B350();
        D_293A9C = 4;
        break;
    case 4:
        F_3B498();
        D_274654 = 0xF00;
        F_5AFF0();
        break;
    case 6:
        F_5D660();
        break;
    case 9:
        D_279653 = 0;
        F_3B5E4();
        F_3B534();
        F_60DB8();
        break;
    case 10:
        F_60E8C();
    case 3:
    case 5:
    case 11:
        F_5C050();
        break;
    }
}
