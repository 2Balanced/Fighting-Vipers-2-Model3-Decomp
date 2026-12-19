/* FUNC 0x72018 0x84 */
extern unsigned int D_580EA4, D_5813F0;
extern unsigned int *D_75108, *D_7510C;
extern void F_72394(int);

void F_72018(void)
{
    unsigned int a = D_580EA4;
    unsigned int b = D_5813F0;

    if ((a & 0x10) && !(b & 0x20000000) && !(*D_75108 & 0xe))
        F_72394(1);
    else if ((a & 0x20) && !(b & 0x10000000) && !(*D_7510C & 0xe))
        F_72394(2);
}
