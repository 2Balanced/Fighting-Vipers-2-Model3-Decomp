/* FUNC 0x6CF74 0x14C */
extern unsigned char D_581465, D_2924FC, D_12054D, D_120557;
extern int D_591D14;
extern void F_6D0C0(signed char), F_6D130(signed char), F_6D1B4(signed char), F_6D224(signed char);
extern void F_6D294(signed char), F_6D2F8(signed char), F_6D364(signed char), F_6D430(signed char);
extern void F_6D3D0(void), F_6D3E8(void), F_6D5AC(void), F_6D494(void), F_6D4AC(void), F_6D4DC(void);
extern void F_6D4F4(void), F_6D558(void);

void F_6CF74(signed char dir)
{
    switch (D_581465) {
    case 0:
        F_6D0C0(dir);
        break;
    case 1:
        F_6D130(dir);
        break;
    case 2:
        F_6D1B4(dir);
        break;
    case 3:
        F_6D224(dir);
        break;
    case 4:
        F_6D294(dir);
        break;
    case 5:
        F_6D2F8(dir);
        break;
    case 6:
        F_6D364(dir);
        break;
    case 7:
        F_6D3D0();
        break;
    case 8:
        F_6D3E8();
        break;
    case 9:
        if (D_2924FC != 0 || (D_591D14 & 0x400000))
            F_6D430(dir);
        else
            F_6D5AC();
        break;
    case 10:
        F_6D494();
        break;
    case 11:
        if (D_12054D > 2)
            F_6D4AC();
        break;
    case 12:
        if (D_120557 == 0)
            F_6D4DC();
        break;
    case 13:
        F_6D4F4();
        break;
    case 14:
        F_6D558();
        break;
    }
}
