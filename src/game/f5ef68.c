/* FUNC 0x5EF68 0x60 */
extern int D_5813F0, D_75108, D_7510C;
extern int F_5EFC8(int, int, int);

void F_5EF68(void)
{
    int p = D_5813F0;

    p = F_5EFC8(p, D_75108, 0x20000000);
    p = F_5EFC8(p, D_7510C, 0x10000000);
    D_5813F0 = p;
}
