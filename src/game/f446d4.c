/* FUNC 0x446D4 0x18C */
/* RODATA 0xA1588 */
typedef struct {
    char pad0[0x5C];
    float f5C;                     /* 0x5C */
} Sub;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x14 - 4];
    float f14;                     /* 0x14 */
    char pad18[0x6C - 0x18];
    int w6C;                       /* 0x6C */
    char pad70[0x88 - 0x70];
    Sub *p88;                      /* 0x88 */
    char pad8C[0x94 - 0x8C];
    float f94;                     /* 0x94 */
    char pad98[4];
    float f9C;                     /* 0x9C */
    char padA0[4];
    float fA4;                     /* 0xA4 */
    float fA8;                     /* 0xA8 */
    char padAC[0x1A38 - 0xAC];
    short s1A38;                   /* 0x1A38 */
    char pad1A3A[0x1AA0 - 0x1A3A];
    int w1AA0;                     /* 0x1AA0 */
    char pad1AA4[0x604E - 0x1AA4];
    unsigned char b604E;           /* 0x604E */
} Player;

register Player *g asm("r14");

extern float D_5813F8, D_5813FC;
extern unsigned char D_58FD9F;

void F_446D4(void)
{
    int f = g->w6C;

    if (f & 0x20000) {
        if (f & 0x2000) {
            if (f & 0x8000)
                g->fA8 = 0;
        } else
            g->fA8 = 0;
    } else if ((f & 0x1000) && g->s1A38 == 4)
        g->fA8 = 0;
    else if (f & 4)
        g->fA8 = 0;
    else
        g->fA8 = g->p88->f5C;
    if ((g->w1AA0 ^ f) & 4) {
        g->f14 = g->fA8;
        if (g->b604E != 0)
            g->f14 -= D_5813FC;
    }
    if (g->f94 < -D_5813F8 || D_5813F8 < g->f94 || g->f9C < -D_5813F8 || D_5813F8 < g->f9C) {
        if (D_58FD9F == 4 && (g->w0 & 8)) {
            g->fA8 -= 1.0f;
            g->fA4 = -1.0f;
        } else {
            g->fA8 -= D_5813FC;
            g->fA4 = -D_5813FC;
        }
        g->w0 |= 0x8000;
    } else {
        g->fA4 = 0;
        g->w0 &= ~0x8000;
    }
}
