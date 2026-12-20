/* FUNC 0x4B270 0xEC */
/* RODATA 0xA1C88 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x20 - 4];
    float f20;                     /* 0x20 */
    char pad24[0x5E - 0x24];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x98 - 0x70];
    float f98;                     /* 0x98 */
    char pad9C[0xA4 - 0x9C];
    float fA4;                     /* 0xA4 */
    char padA8[0x1B0 - 0xA8];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0xEFC - 0x1B4];
    int wEFC;                      /* 0xEFC */
    char padF00[0x1A08 - 0xF00];
    float f1A08;                   /* 0x1A08 */
    char pad1A0C[0x1A36 - 0x1A0C];
    short s1A36;                   /* 0x1A36 */
} Player;

register Player *g asm("r14");

extern float sqrt_fast(float);

short F_4B270(float y)
{
    float a, v, d;
    short n;

    if (!(g->w0 & 0x20000000)) {
        n = 0;
        if (g->w6C & 0x1000)
            n = g->s1A36 - g->s5E + 1;
    } else if (g->wEFC & 0x100000) {
        n = g->s1A36 - g->s5E + 1;
    } else {
        a = g->f1A08 * g->f1B0;
        v = g->f20 - a * 0.5;
        d = g->f98 - y - g->fA4;
        n = (sqrt_fast(v * v + a * 2 * d) + v) / a;
    }
    if (n < 0)
        n = 0;
    return n;
}
