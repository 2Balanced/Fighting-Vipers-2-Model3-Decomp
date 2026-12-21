/* FUNC 0x33C68 0x100 */
#include "jtag.h"

extern int scan_pattern_no, scan_error_count;
extern ScanError *scan_errors;
extern void jtag_scan();

/* Does a scan and adds the bits that differ from the expected ones, where the mask counts them, to
   the list of errors. */
void jtag_test_pattern(unsigned int *bits, int b, int c, int n, int e, int f, int g, int h, int i,
             unsigned int *other, unsigned int *mask)
{
    unsigned int k, s, w;
    scan_pattern_no++;
    jtag_scan(bits, b, c, n, e, f, g, h, i);
    for (k = 0; k < n; k++) {
        s = k & 0x1F;
        w = k >> 5;
        if ((mask[w] >> s) & 1) {
            if (((bits[w] >> s) & 1) != ((other[w] >> s) & 1)) {
                scan_errors[scan_error_count].pattern = scan_pattern_no;
                scan_errors[scan_error_count].bit = k;
                scan_errors[scan_error_count].value = (bits[w] >> s) & 1;
                scan_error_count++;
            }
        }
    }
}
