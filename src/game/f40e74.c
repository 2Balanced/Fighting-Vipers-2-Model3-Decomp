/* FUNC 0x40E74 0x248 */
/* RODATA 0xA1510 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    short sC;                      /* 0xC */
    char padE[0x48 - 0xE];
    int w48;                       /* 0x48 */
    char pad4C[0x6C - 0x4C];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0x1AE - 0x74];
    unsigned short h1AE;           /* 0x1AE */
    char pad1B0[0xE20 - 0x1B0];
    float fE20, fE24, fE28, fE2C;  /* 0xE20 */
    char padE30[0x19E0 - 0xE30];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A6C - 0x19E4];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[2];
    unsigned char b1A70;           /* 0x1A70 */
    char pad1A71[0x2330 - 0x1A71];
    int w2330;                     /* 0x2330 */
    char pad2334[0x5E14 - 0x2334];
    float f5E14, f5E18, f5E1C;     /* 0x5E14 */
    float f5E20, f5E24, f5E28;     /* 0x5E20 */
    float f5E2C, f5E30;            /* 0x5E2C */
    char pad5E34[4];
    signed char b5E38;             /* 0x5E38 */
    char pad5E39[0x6040 - 0x5E39];
    short s6040;                   /* 0x6040 */
    char pad6042[0x6055 - 0x6042];
    unsigned char b6055;           /* 0x6055 */
    char pad6056[0x60A4 - 0x6056];
    int w60A4;                     /* 0x60A4 */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

extern const signed char D_A14C4[16];
extern const unsigned short D_A14D4[4];

void F_40E74(unsigned char *p)
{
    int w = g->w48;
    int f = g->w6C;
    int v, u, t, v2;
    signed char a, b;

    g->w2330 = 1;
    g2->b1A70 = p[1];
    g2->w60A4 = 0;
    if (w & 0x400000)
        g->w60A4 = 7;
    else
        g->w60A4 = 5;
    if (g2->w19E0 < 0) {
        if (w & 0x400000)
            g->w60A4 = 8;
        else
            g->w60A4 = 6;
    }
    if (!(f & 0x1000)) {
        if (g2->s6040 == 0 && !(g->w6C & 0x2000)) {
            g2->b6055 = 0;
        } else {
            g2->b6055++;
            g->w60A4 = 9;
        }
    } else {
        g2->b6055 = 1;
        g2->w60A4 = 10;
        g->w60A4 = 0;
    }
    if (g->w48 & 0xC0000) {
        g->w0 &= 0xFDDFFFFF;
        g2->w0 &= 0xFDDFFFFF;
        g->w6C &= ~0x400;
        g2->w6C &= ~0x400;
    } else {
        w = g->w0;
        t = g->w6C;
        u = g2->w0;
        w &= ~0x2000000;
        w |= u & 0x2000000;
        w &= ~0x200000;
        w |= u & 0x200000;
        v2 = g2->w6C;
        g->w0 = w;
        t = (t & ~0x400) | (v2 & 0x400);
        g->w6C = t;
    }
    if (g->w6C & 0x3000)
        return;
    if (g2->w6C & 0x3000)
        return;
    if (g->w70 & 0xC0000)
        return;
    if (g2->w70 & 0xC0000)
        return;
    v = g->w48;
    b = D_A14C4[g->h1AE >> 12];
    a = b;
    if (!(v & 0x800000))
        b += 2;
    if (v & 0x80000)
        b -= 1;
    else if (v & 0x40000)
        b += 1;
    g->b5E38 = a;
    g->f5E14 = g->f5E20 = g->f5E24 = g->f5E30 = 0;
    g->f5E18 = -g->fE20;
    g->f5E1C = g->fE24;
    g->f5E28 = g->fE28;
    g->f5E2C = -g->fE2C;
    g->sC = D_A14D4[a];
    g2->sC = D_A14D4[b & 3];
    g->s1A6C = 0;
    g2->s1A6C = 0;
    g->w6C &= ~0x2000000;
    g2->w6C &= ~0x2000000;
}
