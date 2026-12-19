/* FUNC 0x32DEC 0x44 */
#include "ppc.h"

extern int D_3003CC[];
extern int D_580C78;

void F_32DEC(unsigned int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        D_3003CC[i] = LOAD_LE32(p + i) & 0xFFFFFF;
    D_580C78 = n;
}
