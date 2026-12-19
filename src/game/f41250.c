/* FUNC 0x41250 0x114 */
/* RODATA 0xA1520 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x20 - 4];
    float f20;                     /* 0x20 */
    char pad24[0x58 - 0x24];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xAC - 0x70];
    short sAC;                     /* 0xAC */
    char padAE[0x1A34 - 0xAE];
    short s1A34, s1A36;            /* 0x1A34 */
} Player;

register Player *g asm("r14");

void F_41250(void)
{
    int f = g->w0;
    int t = g->s5E;
    short e = g->s1A36;
    short u = t;

    if ((f & 0x10040000) == 0x40000) {
        if (t < e) {
            g->f58 = e;
            g->s5E = e;
            g->w6C |= 0x1000000;
        }
    } else if (f & 0x20000000) {
        if (g->f20 < 0) {
            f &= ~0x10000000;
            g->w0 = f;
        }
        e++;
        e -= g->sAC;
        if (e > 0) {
            if (u < e)
                return;
        }
        if (g->s5E > g->s1A34) {
            g->f58 = g->s1A34;
            g->s5E = g->f58;
        }
    }
}
