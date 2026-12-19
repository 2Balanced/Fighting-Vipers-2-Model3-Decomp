/* FUNC 0x33B04 0xB4 */
extern int D_580C54, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48;
extern char D_300288[], D_300000[];
extern void F_337AC();
extern void F_335A0();

void F_33B04(void)
{
    unsigned int buf[12];
    int pair[2];
    unsigned int i;

    for (i = 1; i <= 6; i++)
        F_337AC(0, 1);
    F_337AC(0, 0);
    pair[0] = 3;
    pair[1] = D_580C54;
    F_335A0(buf, D_300288, D_300000, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, pair);
}
