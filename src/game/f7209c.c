/* FUNC 0x7209C 0xBC */
extern unsigned int D_580EA4, D_5813F0;
extern unsigned char D_5814A9;
extern unsigned int *D_75108, *D_7510C;
extern void credit_join(int);
extern void credit_begin(int);

/* Start during the attract mode and the choice of the fighter. */
void start_button_begin(void)
{
    unsigned int a = D_580EA4;
    unsigned int b = D_5813F0;

    if ((a & 0x10) && !(b & 0x20000000) && !(*D_75108 & 0xe)) {
        if (D_5814A9 == 2)
            credit_join(1);
        else
            credit_begin(1);
    } else if ((a & 0x20) && !(b & 0x10000000) && !(*D_7510C & 0xe)) {
        if (D_5814A9 == 1)
            credit_join(2);
        else
            credit_begin(2);
    }
}
