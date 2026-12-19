/* FUNC 0x4B04C 0xF8 */
/* RODATA 0xA1C30 */
/* Adds the argument to the counter at 0x1B9 and steps a point from 1.2 by a
   speed that falls by 0x1B0 each step, up to the counter's value (at most 100
   steps): when it reaches 0x14 the speed goes to 0x20, the steps left to
   0xAC, and the result is 1. */
typedef struct {
    char pad0[0x14];
    float f14;                     /* 0x14 */
    char pad18[0x20 - 0x18];
    float f20;                     /* 0x20 */
    char pad24[0xAC - 0x24];
    short hAC;                     /* 0xAC */
    char padAE[0x10C - 0xAE];
    float f10C;                    /* 0x10C */
    char pad110[0x1B0 - 0x110];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0x1B9 - 0x1B4];
    unsigned char b1B9;            /* 0x1B9 */
    char pad1BA[0x1A04 - 0x1BA];
    float f1A04;                   /* 0x1A04 */
} Player;

register Player *g asm("r14");

int F_4B04C(short a)
{
    int n;
    int k;
    short i;
    float fn;
    float d;
    float v;
    float x;
    float gr;
    float lim;

    k = g->b1B9 + a;
    n = (unsigned char)k;
    fn = n;
    d = fn + 1.0;
    gr = g->f1B0;
    v = (gr - g->f10C) * d * 0.5;
    v += (g->f1A04 - 1.2) / d;
    g->b1B9 = k;
    lim = g->f14;
    x = 1.2f;
    i = 1;
    for (;;) {
        if (i > n)
            return 0;
        x += v;
        v -= gr;
        if (lim > x) {
            if (i++ >= 100)
                return 0;
        } else {
            g->f20 = v;
            g->hAC = (signed char)(n - i);
            return 1;
        }
    }
}
