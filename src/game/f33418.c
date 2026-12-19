/* FUNC 0x33418 0x94 */
#include "ppc.h"

extern void F_8FB0(int, int *, int);
extern void F_8FE0(void);

void F_33418(int a, int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
    F_8FB0(a, p, n);
    F_8FE0();
    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
}
