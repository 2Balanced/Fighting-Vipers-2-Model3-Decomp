/* FUNC 0x540C4 0x210 */
/* RODATA 0xA2570 */
#include "skeleton.h"

extern unsigned short *D_580D08, *D_580D00;
extern unsigned char *D_580D0C;
extern unsigned short D_580D04;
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

        n = *D_580D08++;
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
            unsigned char c = *D_580D0C++;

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
            v->t = *D_580D00++ * (1.0 / 30.0);
            key_unpack(*p, v);
        }
        v->t = (D_580D04 - 1) * (1.0 / 30.0);
        key_unpack(*p, v);
    } else {
        *out = 0;
    }
}
