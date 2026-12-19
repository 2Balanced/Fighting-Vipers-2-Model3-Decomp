/* FUNC 0x32F60 0x128 */
#include "ppc.h"

extern int D_580C7C, D_580C84;
extern void F_32DC0(char *);
extern void F_32DEC(unsigned int *, unsigned int);
extern void F_32E30(int *, unsigned int);
extern void F_32E68(int *, int *, unsigned int);

void F_32F60(int *p, int kind)
{
    unsigned int a;
    unsigned int n;

    while (*p != -1) {
        LOAD_LE32_TO(a, p++);
        LOAD_LE32_TO(n, p++);
        if (kind == 0 && (unsigned int)a < 0x80000) {
            a -= 0x10;
            if (a == 0)
                F_32DC0((char *)p);
            if (a == D_580C7C)
                F_32DEC((unsigned int *)p, n);
            if (a == D_580C84)
                F_32E30(p, n);
            F_32E68((int *)(a | 0x8E000000), p, n);
        } else if (kind == 1 && (unsigned int)a >= 0x100000) {
            a |= 0x8C000000;
            F_32E68((int *)a, p, n);
        }
        p += n;
    }
}
