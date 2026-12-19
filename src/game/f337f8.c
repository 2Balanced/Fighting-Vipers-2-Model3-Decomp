/* FUNC 0x337F8 0x1A4 */
extern int F_337AC();

void F_337F8(unsigned int *a, unsigned int *b, unsigned int *c, unsigned int n, unsigned char d, unsigned int e)
{
    unsigned int i;
    unsigned int v = 0;
    unsigned int x;

    if (d == 0)
        F_337AC(0, 1);
    F_337AC(0, 0);
    F_337AC(0, 0);
    for (i = 0; i < e; i++)
        v = F_337AC(v, 0);
    v = F_337AC(0, 0);
    for (i = 0; i < n - e; i++) {
        if (i & 0x1F)
            a[i >> 5] |= v << (i & 0x1F);
        else
            a[i >> 5] = v;
        x = (b[i >> 5] >> (i & 0x1F)) & 1;
        v = F_337AC((c[i >> 5] >> (i & 0x1F)) & 1 ? x : v, i == n - e - 1);
    }
    F_337AC(0, 1);
    F_337AC(0, 0);
}
