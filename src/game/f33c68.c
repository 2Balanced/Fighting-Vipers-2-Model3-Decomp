/* FUNC 0x33C68 0x100 */
typedef struct {
    int id;             /* 0x0 */
    unsigned int k;     /* 0x4 */
    unsigned int v;     /* 0x8 */
} Change;               /* 0xC bytes */

extern int D_580C58, D_580C34;
extern Change *D_580C38;
extern void F_335A0();

void F_33C68(unsigned int *bits, int b, int c, int n, int e, int f, int g, int h, int i,
             unsigned int *other, unsigned int *mask)
{
    unsigned int k, s, w;
    D_580C58++;
    F_335A0(bits, b, c, n, e, f, g, h, i);
    for (k = 0; k < n; k++) {
        s = k & 0x1F;
        w = k >> 5;
        if ((mask[w] >> s) & 1) {
            if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1)) {
                D_580C38[D_580C34].id = D_580C58;
                D_580C38[D_580C34].k = k;
                D_580C38[D_580C34].v = (bits[w] >> s) & 1;
                D_580C34++;
            }
        }
    }
}
