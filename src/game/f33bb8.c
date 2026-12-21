/* FUNC 0x33BB8 0xB0 */
extern int jtag_other_chips;
extern void jtag_scan();

/* Does a scan and says whether what comes out differs from what is expected. */
int jtag_scan_compare(unsigned int *bits, int b, int c, int n, int e, int f, int g, int h, int i,
            unsigned int *other)
{
    unsigned int k, count, s, w;
    int diff;

    jtag_scan(bits, b, c, n, e, f, g, h, i);
    count = n - jtag_other_chips;
    diff = 0;
    for (k = 0; k < count; k++) {
        s = k & 0x1F;
        w = k >> 5;
        if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1))
            diff = 1;
    }
    return diff;
}
