/* FUNC 0x73764 0x20 */
register int a asm("r14");
register int b asm("r15");
extern int D_580DE8, D_580DF8;

void F_73764(void)
{
    int t;

    a = D_580DE8;
    t = D_580DF8;
    D_580DF8 = a;
    b = t;
    D_580DE8 = b;
}
