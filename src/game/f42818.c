/* FUNC 0x42818 0x124 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    short sC;                      /* 0xC */
    char padE[0x5E - 0xE];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xAE - 0x70];
    short sAE, sB0, sB2;           /* 0xAE */
    char padB4[0x1AA - 0xB4];
    short s1AA;                    /* 0x1AA */
    char pad1AC[0xEFA - 0x1AC];
    unsigned char bEFA;            /* 0xEFA */
    char padEFB[0x19E0 - 0xEFB];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A28 - 0x19E4];
    short s1A28, s1A2A, s1A2C, s1A2E, s1A30, s1A32, s1A34, s1A36, s1A38; /* 0x1A28 */
    char pad1A3A[0x1A6C - 0x1A3A];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[0x1AAE - 0x1A6E];
    short s1AAE;                   /* 0x1AAE */
    char pad1AB0[0x1B14 - 0x1AB0];
    short s1B14;                   /* 0x1B14 */
    char pad1B16[0x6040 - 0x1B16];
    short s6040;                   /* 0x6040 */
    char pad6042[0x6053 - 0x6042];
    unsigned char b6053, b6054, b6055; /* 0x6053 */
} Player;

register Player *g asm("r14");

void F_42818(void)
{
    int k = g->w6C;
    int f = g->w0;
    int t, m, h;

    g->bEFA = 0;
    g->s1B14 = g->s1AA;
    if (k & 0x2000000)
        g->sB2 = g->sC + g->s1A6C;
    else
        g->sB2 = g->sC;
    if (g->w6C < 0) {
        if (k & 0x10000000) {
                f |= 0x800000;
            } else {
                f &= ~0x800000;
            }
    } else {
        h = g->s1A28 >> 1;
        t = g->s5E;
        m = g->s1A38;
        if (k & 0x10000000) {
            if (g->w19E0 & 0x800000)
                f |= 0x800000;
            else if (m & 0x80)
                f |= 0x800000;
            else if (m == 4)
                f |= 0x800000;
            else if (t > h)
                f |= 0x800000;
            else
                f &= ~0x800000;
        } else {
            if (!(m & 0x80))
                f &= ~0x800000;
            else if (t > h)
                f &= ~0x800000;
            else
                f |= 0x800000;
        }
    }
    if ((k & 0x800000) || (k >= 0 && !(f & 0x8000000) && g->sAE == 0 && g->s1AAE == 0
            && (g->w19E0 >= 0 || g->s5E != g->s1A30))) {
        g->b6053 = 0;
        g->s6040 = 0;
    }
    if (!(g->w6C & 0x1000))
        g->b6055 = 0;
    g->w0 = f;
}
