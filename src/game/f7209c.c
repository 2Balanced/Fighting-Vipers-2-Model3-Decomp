/* FUNC 0x7209C 0xBC */
extern unsigned int D_580EA4, D_5813F0;
extern unsigned char D_5814A9;
extern unsigned int *D_75108, *D_7510C;
extern void F_72394(int);
extern void F_721D8(int);

void F_7209C(void)
{
    unsigned int a = D_580EA4;
    unsigned int b = D_5813F0;

    if ((a & 0x10) && !(b & 0x20000000) && !(*D_75108 & 0xe)) {
        if (D_5814A9 == 2)
            F_72394(1);
        else
            F_721D8(1);
    } else if ((a & 0x20) && !(b & 0x10000000) && !(*D_7510C & 0xe)) {
        if (D_5814A9 == 1)
            F_72394(2);
        else
            F_721D8(2);
    }
}
