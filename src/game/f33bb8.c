/* FUNC 0x33BB8 0xB0 */
extern int D_580BEC;
extern void F_335A0();

int F_33BB8(unsigned int *bits, int b, int c, int n, int e, int f, int g, int h, int i,
            unsigned int *other)
{
    unsigned int k, count, s, w;
    int diff;

    F_335A0(bits, b, c, n, e, f, g, h, i);
    count = n - D_580BEC;
    diff = 0;
    for (k = 0; k < count; k++) {
        s = k & 0x1F;
        w = k >> 5;
        if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1))
            diff = 1;
    }
    return diff;
}
