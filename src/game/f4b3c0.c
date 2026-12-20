/* FUNC 0x4B3C0 0x290 */
/* RODATA 0xA1C90 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x14 - 4];
    float f14;                     /* 0x14 */
    char pad18[4];
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x4C - 0x28];
    union {
        int w;
        struct { unsigned char b4C, b4D; unsigned short h4E; } b;
    } u4C;                         /* 0x4C */
    int w50;                       /* 0x50 */
    char pad54[4];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xA8 - 0x70];
    float fA8;                     /* 0xA8 */
    char padAC[0xBA - 0xAC];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xD8 - 0xBB];
    int wD8;                       /* 0xD8 */
    char padDC[0xF8 - 0xDC];
    float fF8, fFC, f100;          /* 0xF8 */
    char pad104[4];
    float f108, f10C, f110;        /* 0x108 */
    char pad114[0x1B0 - 0x114];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0xEFB - 0x1B4];
    unsigned char bEFB;            /* 0xEFB */
    int wEFC;                      /* 0xEFC */
    char padF00[0xF2A - 0xF00];
    unsigned char bF2A;            /* 0xF2A */
    char padF2B[0x1A28 - 0xF2B];
    short s1A28;                   /* 0x1A28 */
    char pad1A2A[0x1A32 - 0x1A2A];
    short s1A32;                   /* 0x1A32 */
    char pad1A34[2];
    short s1A36;                   /* 0x1A36 */
    char pad1A38[0x2338 - 0x1A38];
    int w2338;                     /* 0x2338 */
    char pad233C[0x6052 - 0x233C];
    unsigned char b6052;           /* 0x6052 */
    char pad6053;
    unsigned char b6054;           /* 0x6054 */
} G;

register G *g asm("r14");

extern float D_5813E8;
extern int F_42E60(unsigned short);
extern void F_43C1C(int, int), F_43BD8(int, int), player_hits_wall(void), F_4B364(void);

void F_4B3C0(void)
{
    unsigned char n;

    switch (g->bBA) {
    case 0:
        g->wEFC = g->w2338 = 0;
        g->f20 = 0;
        g->bF2A = 0;
        g->w0 |= 0x8000000;
        g->f108 = g->f10C = g->f110 = 0;
        n = g->u4C.b.b4D;
        if (n == 1) {
            g->w6C &= ~0x2000000;
            F_42E60(g->u4C.b.h4E);
            g->b6054 = 0;
            g->bBA = 4;
            break;
        }
        F_42E60(g->u4C.b.h4E);
        if (n == 2) {
            F_43C1C(g->w0, g->w6C);
            g->f1C = g->f20 = g->f24 = 0;
            g->bBA = 3;
            break;
        }
        if (g->s1A32 == -1) {
            g->bBA = 4;
            break;
        }
        g->bBA = 1;
    case 1:
        if (g->s5E < g->s1A32)
            break;
        g->f1C = g->fF8;
        g->f20 = g->fFC;
        g->f24 = g->f100;
        g->f1B0 = D_5813E8;
        F_43BD8(g->w0, g->w6C);
        g->bBA = 2;
        break;
    case 2:
        player_hits_wall();
        if (g->w0 & 0x20000000)
            break;
        g->f58 = g->s1A36;
        g->s5E = g->s1A36;
        if (!(g->bEFB & 2))
            g->f14 = g->fA8;
        if (g->wD8 != 0)
            g->b6052 = 1;
        F_4B364();
        g->bBA = 4;
        break;
    case 3:
        player_hits_wall();
        if (g->s5E < g->s1A36)
            break;
        F_4B364();
        g->bBA = 4;
        break;
    case 4:
        if (g->s5E < g->s1A28)
            break;
        if (g->w6C & 0x10000) {
            g->u4C.w = 0;
            g->w0 &= ~0x8000000;
        } else {
            g->w50 = 0xB000000;
        }
        break;
    }
}
