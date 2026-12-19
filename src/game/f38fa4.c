/* FUNC 0x38FA4 0xEC */
/* SYM D_FE10001C 0xFE10001C */
extern unsigned int D_274314;
extern volatile unsigned char D_FE10001C;
extern int D_580E28;
extern unsigned char D_110B20;
extern unsigned char D_580F00, D_580F01, D_580F02, D_580F03;
extern unsigned int D_591D14;
extern unsigned int D_58FD4C;
extern unsigned char D_58FD99;

extern void F_3B440(void);
extern void F_20C10(void);
extern void F_20A5C(void);
extern void F_21300(void);
extern void F_71D3C(void);
extern void F_A614(void);
extern void F_ABC4(void);
extern void F_A690(void);
extern void F_4EDC(void);
extern void F_39128(void);
extern void F_224EC(void);
extern void F_392C0(void);
extern void F_55D5C(void);
extern void F_5004(void);

void F_38FA4(void)
{
    unsigned int t;

    asm volatile ("mftb %0" : "=r" (t));
    D_274314 = t;
    D_FE10001C = -D_580E28++;
    F_3B440();
    F_20C10();
    if (D_110B20 != 1) {
        D_580F03 = 0;
        D_580F02 = 0;
        D_580F01 = 0;
        D_580F00 = 0;
        D_591D14 = 0;
    }
    F_20A5C();
    F_21300();
    F_71D3C();
    if ((D_58FD4C & 0xC00) && D_58FD99 < 0x20) {
        F_A614();
        F_ABC4();
        F_A690();
    } else {
        F_4EDC();
        F_A614();
        F_ABC4();
        F_A690();
        F_39128();
        F_224EC();
        F_392C0();
        F_55D5C();
        F_5004();
    }
}
