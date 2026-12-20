/* FUNC 0x33C68 0x100 */
#include "jtag.h"

extern int D_580C58, D_580C34;
extern ScanError *D_580C38;
extern void jtag_scan();

/* Does a scan and adds the bits that differ from the expected ones, where the mask counts them, to
   the list of errors. */
void jtag_test_pattern(unsigned int *bits, int b, int c, int n, int e, int f, int g, int h, int i,
             unsigned int *other, unsigned int *mask)
{
    unsigned int k, s, w;
    D_580C58++;
    jtag_scan(bits, b, c, n, e, f, g, h, i);
    for (k = 0; k < n; k++) {
        s = k & 0x1F;
        w = k >> 5;
        if ((mask[w] >> s) & 1) {
            if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1)) {
                D_580C38[D_580C34].pattern = D_580C58;
                D_580C38[D_580C34].bit = k;
                D_580C38[D_580C34].value = (bits[w] >> s) & 1;
                D_580C34++;
            }
        }
    }
}
