/* FUNC 0x337F8 0x1A4 */
extern int jtag_clock();

/* Shifts n bits through the data register of one chip. */
void jtag_shift_data(unsigned int *a, unsigned int *b, unsigned int *c, unsigned int n, unsigned char d,
                     unsigned int e)
{
    unsigned int i;
    unsigned int v = 0;
    unsigned int x;

    if (d == 0)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
    jtag_clock(0, 0);
    for (i = 0; i < e; i++)
        v = jtag_clock(v, 0);
    v = jtag_clock(0, 0);
    for (i = 0; i < n - e; i++) {
        if (i & 0x1F)
            a[i >> 5] |= v << (i & 0x1F);
        else
            a[i >> 5] = v;
        x = (b[i >> 5] >> (i & 0x1F)) & 1;
        v = jtag_clock((c[i >> 5] >> (i & 0x1F)) & 1 ? x : v, i == n - e - 1);
    }
    jtag_clock(0, 1);
    jtag_clock(0, 0);
}
