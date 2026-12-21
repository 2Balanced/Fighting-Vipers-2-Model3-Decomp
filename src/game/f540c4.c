/* FUNC 0x540C4 0x210 */
/* RODATA 0xA2570 */
#include "skeleton.h"

extern unsigned short *unpack_counts, *unpack_times;
extern unsigned char *unpack_kinds;
extern unsigned short unpack_frames;
extern Key *keys_take(int count);
extern void key_unpack(int n, Key *v);

/* Unpacks one curve: which values each key has, then its times. */
void curve_unpack(int *cnt, Key **out, int on)
{
    int kind[400];
    int i, n, m;
    int *p;
    Key *v;

    if (on != 0) {
        int k, a, b;

        n = *unpack_counts++;
        m = n + 2;
        *cnt = m;
        *out = keys_take(m);
        p = kind;
        v = *out;
        if (m > 400) {
            while (1)
                ;
        }
        k = *cnt >> 2;
        if (*cnt & 3)
            k++;
        for (a = 0; a < k; a++) {
            unsigned char c = *unpack_kinds++;

            for (b = 3; b >= 0; b--) {
                *p++ = c >> 6;
                c <<= 2;
            }
        }
        v->t = 0;
        p = kind;
        key_unpack(*p, v);
        p++;
        v++;
        for (i = 0; i < n; i++, p++, v++) {
            v->t = *unpack_times++ * (1.0 / 30.0);
            key_unpack(*p, v);
        }
        v->t = (unpack_frames - 1) * (1.0 / 30.0);
        key_unpack(*p, v);
    } else {
        *out = 0;
    }
}
