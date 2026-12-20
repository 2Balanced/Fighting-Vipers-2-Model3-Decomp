/* FUNC 0x42B78 0x2C0 */
/* RODATA 0xA1548 */
/* DATA 0x27489C */
typedef struct {
    short h0, h2, h4;
} Turn;                            /* 0x6 */

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0xC - 4];
    short sC;                      /* 0xC */
    char padE[0x10 - 0xE];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x6C - 0x1C];
    unsigned int w6C;              /* 0x6C */
    char pad70[0x94 - 0x70];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xB2 - 0xA0];
    short sB2, sB4;                /* 0xB2 */
    char padB6[0x1AE - 0xB6];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0x1A2C - 0x1B0];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1A72 - 0x1A2E];
    unsigned char b1A72;           /* 0x1A72 */
    char pad1A73[0x1A7A - 0x1A73];
    unsigned char b1A7A;           /* 0x1A7A */
    char pad1A7B[0x1B0C - 0x1A7B];
    short s1B0C;                   /* 0x1B0C */
    char pad1B0E[0x6072 - 0x1B0E];
    short s6072;                   /* 0x6072 */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

extern const Turn D_A1408[];
extern const signed char D_A14C4[16];
extern const short D_A14D4[4];
extern float D_5817F4;
extern float D_58172C[2];
extern void rotate_2d_to_scratch(int, float, float);

short D_27489C = 364;

void F_42B78(signed char n)
{
    const Turn *t;
    short d, a, lim;
    float x, z;

    if (n == 1) {
        if (g2->w6C & 0x10000)
            n = 1;
        else
            n = 0;
    }
    switch (n) {
    case 3:
        d = g2->s1B0C - g->sC;
        break;
    case 7:
        d = g->sB4 - g->s1AE;
        break;
    case 9:
        d = D_A14D4[g->b1A7A] - g->sB2;
        break;
    default:
        d = g->sB4 - g->sB2;
        break;
    }
    if (d > D_27489C || d < -D_27489C) {
        t = &D_A1408[n];
        a = t->h0;
        lim = t->h2;
        if (t->h4 != 2 && (d < -lim || d >= lim)) {
            if (t->h4 == 1)
                return;
            if (t->h4 == 0)
                d -= 0x8000;
        }
        a = a * D_5817F4;
        if (d < -a)
            d = -a;
        else if (d > a)
            d = a;
        a >>= 2;
        if (d > -a && d < a)
            return;
        if (!(g->w0 & 0x20000000) || !(g->b1A72 & 1)) {
            x = g->f94;
            z = g->f9C;
            rotate_2d_to_scratch(d, g->f10 - x, g->f18 - z);
            x += D_58172C[0];
            z += D_58172C[1];
            g->f10 = x;
            g->f18 = z;
        }
        g->s6072 = d;
        g->sC += d;
    }
}

static inline short next(int a)
{
    return (a & 0xFFF) ? a - (a & 0xFFF) + 0x1000 : a;
}

void F_42DA0(void)
{
    unsigned int f = g->w6C;
    short a;
    int t;

    if (!(f & 0x3000))
        return;
    if (!(f & 0x40000000))
        return;
    if (f & 0x8000000)
        return;
    if (f & 0x2000) {
        g->sC = g2->s1B0C;
        return;
    }
    a = g->sC;
    t = D_A14D4[D_A14C4[(next(a) >> 12) & 0xF]];
    a = t - a;
    a /= g->s1A2C;
    g->sC += a;
}
