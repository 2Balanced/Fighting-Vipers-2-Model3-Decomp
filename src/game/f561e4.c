/* FUNC 0x561E4 0xD8 */
#include "ppc.h"

extern int F_A49C(void);
extern void F_333F4(int, unsigned int *, int);
extern void F_33518(int);
extern unsigned int D_340504[];
extern int D_2750BC;
extern int D_2750DC;

void F_561E4(int a, int b, unsigned int n)
{
    int t0, d;
    unsigned int *p;

    t0 = F_A49C();
    p = D_340504;
    if (a == 2)
        p += 0x8000;
    STORE_LE32(p, n);
    b |= a;
    STORE_LE32(p + 1, b);
    F_333F4(0x94000000, p, ((n >> 1) + 2) >> 2);
    F_33518(2);
    D_2750BC = 0;
    d = F_A49C() - t0;
    if (d > D_2750DC)
        D_2750DC = d;
}
