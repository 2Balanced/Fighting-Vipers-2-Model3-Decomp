/* FUNC 0x4B144 0x12C */
/* RODATA 0xA1C58 */
#include "ppc.h"

typedef struct {
    char pad0[0x1C];
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x90 - 0x28];
    float f90, f94, f98, f9C;      /* 0x90 */
    char padA0[0xAC - 0xA0];
    short sAC;                     /* 0xAC */
    char padAE[0x1AC0 - 0xAE];
    float f1AC0, f1AC4, f1AC8;     /* 0x1AC0 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

void F_4B144(void)
{
    float x = g2->f1AC0 - g->f94;
    float z = g2->f1AC8 - g->f9C;
    float d, k;
    int n;

    if (x == 0.0 && z == 0.0)
        z = 1.0f;
    d = g->f90;
    n = g->sAC;
    if (n <= 0)
        n = 1;
    k = RSQRTE(x * x + z * z);
    x *= k;
    z *= k;
    if (d >= 5.0)
        d = 5.0f;
    d = d - 0.7;
    if (d <= 0.0)
        d = 0;
    x *= d;
    x /= n;
    z *= d;
    z /= n;
    g->f1C = x;
    g->f24 = z;
}
