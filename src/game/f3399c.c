/* FUNC 0x3399C 0x168 */
extern unsigned int D_580BD0;
extern int F_337AC();

void F_3399C(unsigned int a, unsigned int b, unsigned int c, unsigned int n, unsigned int s)
{
    unsigned int i, k, bit, last;

    F_337AC(0, 1);
    F_337AC(0, 1);
    F_337AC(0, 0);
    F_337AC(0, 0);
    for (i = 0; i < D_580BD0; i++) {
        last = i == D_580BD0 - 1;
        if (i >= s && i < s + n) {
            k = i - s;
            if (k < 0x20)
                bit = (c >> (k & 0x1F)) & 1;
            else if (k < 0x40)
                bit = (b >> (k & 0x1F)) & 1;
            else
                bit = (a >> (k & 0x1F)) & 1;
        } else
            bit = 1;
        F_337AC(bit, last);
    }
    F_337AC(0, 1);
    F_337AC(0, 1);
}
