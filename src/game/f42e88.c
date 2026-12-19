/* FUNC 0x42E88 0x36C */
/* RODATA 0xA1550 */
typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[8];
    short sC;                      /* 0xC */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x58 - 0x1C];
    float f58;                     /* 0x58 */
    short s5C, s5E;                /* 0x5C */
    char pad60[0x6C - 0x60];
    unsigned int w6C, w70;         /* 0x6C */
    char pad74[0x94 - 0x74];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xD8 - 0xA0];
    int wD8;                       /* 0xD8 */
    char padDC[0xE8 - 0xDC];
    int wE8;                       /* 0xE8 */
    char padEC[0x10C - 0xEC];
    float f10C;                    /* 0x10C */
    char pad110[0x1A6 - 0x110];
    short s1A6;                    /* 0x1A6 */
    char pad1A8[0x1AE - 0x1A8];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0x1BA - 0x1B0];
    unsigned char b1BA;            /* 0x1BA */
    char pad1BB[0xEF8 - 0x1BB];
    short sEF8;                    /* 0xEF8 */
    char padEFA[0x1A32 - 0xEFA];
    short s1A32;                   /* 0x1A32 */
    char pad1A34[2];
    short s1A36;                   /* 0x1A36 */
    char pad1A38[0x1A4E - 0x1A38];
    short s1A4E, s1A50;            /* 0x1A4E */
    char pad1A52[0x1A6C - 0x1A52];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[0x2340 - 0x1A6E];
    int w2340, w2344;              /* 0x2340 */
    char pad2348[8];
    unsigned short s2350, s2352;   /* 0x2350 */
    char pad2354[0x5D52 - 0x2354];
    unsigned char b5D52;           /* 0x5D52 */
    char pad5D53[0x5DCC - 0x5D53];
    int w5DCC;                     /* 0x5DCC */
    char pad5DD0[0x5E00 - 0x5DD0];
    int w5E00, w5E04;              /* 0x5E00 */
} Player;

register Player *g asm("r14");

extern void F_4431C(void), F_53424(void), F_446D4(void);
extern void F_431F4(short);

void F_42E88(unsigned char kind, unsigned short no)
{
    unsigned int a, b, f, w;
    short t;
    unsigned short u;
    int n;

    F_4431C();
    g->f58 = 1.0f;
    g->s5E = 1;
    g->f10C = 0;
    g->b1BA = 0;
    g->s1A4E = 0;
    g->s1A50 = 0;
    if (no != 0) {
        a = g->w0;
        b = g->w6C;
        t = g->s1A6C;
        a |= 0x100000;
        if (no & 0x4000) {
            g->b5D52 = 1;
            b &= ~0x6000400;
        }
        if (no & 0x2000) {
            g->b5D52 = 1;
            b &= ~0x4000400;
        }
        if (b & 0x2000000) {
            if ((kind == 1 && (b & 0x20000)) || (b & 0x10000))
                g->sC = g->s1AE;
            else
                g->sC += t;
        }
        if (b & 0x4000000) {
            g->f10 = g->f94;
            g->f18 = g->f9C;
        }
        if (b & 0x400)
            a ^= 0x2000000;
        if (no & 0x8000)
            a ^= 0x2000000;
        no &= 0x1FFF;
        g->s5C = no;
        g->w0 = a;
        F_431F4(no);
        F_53424();
        f = g->w6C;
        w = g->w0;
        if ((f & 0x400100) == 0x100 && (b & 0x2000100) == 0x2000100 && !(f & 0x2000000))
            g->sC += t;
        if (!(a & 0x20000000)) {
            if (g->wD8 != 0)
                f &= ~0x8000000;
        }
        if (no & 0x8000)
            f ^= 0x400;
        if (b & 0x4000000)
            f |= 0x1000000;
        if (f & 0x800000) {
            g->s1A6++;
            g->wE8 = 0;
        }
        if ((w & 0x8000000) || !(f & 0x800000)) {
            g->s2352 = 0;
        } else {
            u = g->s2350;
            g->s2350 = 0;
            if (u == 0) {
                g->s2352 = 0;
            } else {
                g->s2352 = u;
                g->w2340 = g->w2344;
            }
        }
        if (!(w & 0x8000000) && (f & 0x800000)) {
            n = g->w5E00;
            g->w5E00 = 0;
            if (n != 0)
                g->w5E04 = n;
        }
        if (!(a & 0x20000000) && (b & 0x8000000) && (f & 0x20000) && g->s1A36 != 0 && g->s1A32 == 1)
            g->f14 = g->f98;
        if (g->w70 & 8) {
            if (w & 2)
                w &= ~0x800;
        }
        n = 0;
        if (f & 0x40000) {
            n |= 1;
            if (f & 0x10000000)
                n |= 2;
        }
        g->w5DCC = n;
        g->w6C = f;
        g->w0 = w;
    } else {
        g->s5C = 0;
        g->w6C &= 0x16028000;
    }
    F_446D4();
    g->sEF8 = g->sC;
}
