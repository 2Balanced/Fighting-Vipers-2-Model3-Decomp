/* FUNC 0x33B04 0xB4 */
extern int D_580C54, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48;
extern char D_300288[], D_300000[];
extern void jtag_clock();
extern void jtag_scan();

/* Resets the test ports and reads the chips' identification once. */
void jtag_reset(void)
{
    unsigned int buf[12];
    int pair[2];
    unsigned int i;

    for (i = 1; i <= 6; i++)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
    pair[0] = 3;
    pair[1] = D_580C54;
    jtag_scan(buf, D_300288, D_300000, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, pair);
}
