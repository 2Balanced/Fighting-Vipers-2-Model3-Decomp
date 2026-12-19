/* FUNC 0x330D0 0xB8 */
#include "ppc.h"

extern int D_3003CC[];
extern unsigned int D_580C78;
extern void F_A030(void);
extern void F_33518(int);
extern void F_330AC(void *);

void F_330D0(unsigned int *p, int idx)
{
    unsigned int count, val, i;
    unsigned int *q;

    count = LOAD_LE32(p);
    q = p + 1;
    val = LOAD_LE32(q++);
    if (count == val) {
        for (i = 0; i < count; i++)
            D_3003CC[idx + i] = LOAD_LE32(q++) & 0xFFFFFF;
        D_580C78 += count;
        F_A030();
        F_33518(2);
        F_A030();
        F_A030();
        F_330AC(q);
        F_33518(2);
        F_A030();
        F_A030();
    }
}
