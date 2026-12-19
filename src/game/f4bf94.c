/* FUNC 0x4BF94 0x540 */
/* RODATA 0xA1CF0 */
typedef struct {
    char pad0[0x5C];
    float f5C;                     /* 0x5C */
} Info;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x4C - 0x28];
    union {
        int w;
        struct {
            unsigned char b4C, b4D;
            unsigned short h4E;
        } s;
    } u4C;                         /* 0x4C */
    int w50;                       /* 0x50 */
    char pad54[4];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70;                  /* 0x6C */
    char pad74[0x88 - 0x74];
    Info *p88;                     /* 0x88 */
    char pad8C[0x94 - 0x8C];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xAE - 0xA0];
    short sAE;                     /* 0xAE */
    char padB0[0xBA - 0xB0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xE8 - 0xBB];
    int wE8;                       /* 0xE8 */
    char padEC[0x108 - 0xEC];
    float f108, f10C, f110, f114, f118, f11C, f120; /* 0x108 */
    char pad124[0x1A28 - 0x124];
    short s1A28;                   /* 0x1A28 */
    unsigned short h1A2A;          /* 0x1A2A */
    short s1A2C, s1A2E, s1A30, s1A32, s1A34, s1A36; /* 0x1A2C */
    char pad1A38[0x1A3B - 0x1A38];
    unsigned char b1A3B;           /* 0x1A3B */
    char pad1A3C[0x1A88 - 0x1A3C];
    signed char b1A88, b1A89;      /* 0x1A88 */
    char pad1A8A[0x1AB4 - 0x1A8A];
    float f1AB4, f1AB8, f1ABC;     /* 0x1AB4 */
    char pad1AC0[0x1AF4 - 0x1AC0];
    int w1AF4;                     /* 0x1AF4 */
    char pad1AF8[0x1B0C - 0x1AF8];
    unsigned short h1B0C;          /* 0x1B0C */
    char pad1B0E[0x2330 - 0x1B0E];
    int w2330;                     /* 0x2330 */
    char pad2334[0x5E14 - 0x2334];
    struct {
        float x, z;
    } v5E14[4];                    /* 0x5E14 */
    char pad5E34[4];
    signed char b5E38;             /* 0x5E38 */
    char pad5E39[0x6055 - 0x5E39];
    unsigned char b6055, b6056, b6057; /* 0x6055 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_580F00;
extern float D_5817F4;
extern void F_42E38(unsigned short);
extern void F_43C1C(int, int);

void F_4BF94(unsigned char no)
{
    int a, b, w;
    int i;
    int h;

    switch (g->bBA) {
    case 0:
        if (no != 3) {
            g->w0 &= ~0x8000000;
            F_42E38(g->u4C.s.h4E);
        }
        switch (no) {
        case 1:
        case 2:
            if (!(g->w0 & 0x10000000)) {
                g->f1C = 0;
                g->f20 = 0;
                g->f24 = 0;
            }
            break;
        case 5:
            {
                int v = g->u4C.w;

                if (D_580F00 & 0x80) {
                    if (!(v & 0xF0000)) {
                        while (1)
                            ;
                    }
                }
            }
        case 0:
        case 3:
        case 4:
            g->f1C = 0;
            g->f20 = 0;
            g->f24 = 0;
            g->f108 = 0;
            g->f10C = 0;
            g->f110 = 0;
            break;
        }
        g->wE8 = 0x2000;
        g->bBA = 1;
        break;
    case 1:
        switch (no) {
        case 1:
            if ((g->w0 | g2->w1AF4) & 0x20000000)
                return;
            g->f58 = g->s1A36;
            g->s5E = g->s1A36;
            break;
        case 2:
            a = g->w0;
            b = g->w6C;
            if (a & 0x20000000) {
                F_43C1C(a, b);
                g->f20 = 0;
            } else if ((b & 0x40000000) && g->s5E < g->s1A2E) {
                float x = g->f10;
                float t = g->s1A2E - g->s5E;
                float z;

                x += (g2->f1AB4 - x) * D_5817F4 / t;
                z = g->f18;
                z += (g2->f1ABC - z) * D_5817F4 / t;
                b &= ~0x80000;
                g->w6C = b;
                g->f10 = x;
                g->f18 = z;
                return;
            }
            g->f10 = g2->f1AB4;
            g->f14 = g2->f1AB8;
            g->f18 = g2->f1ABC;
            g->hC = g2->h1B0C;
            break;
        case 0:
        case 3:
        case 4:
        case 5:
            if (g->w6C & 0x40000000) {
                float x, z, dx, dz;

                x = g->f10;
                z = g->f18;
                dx = g2->f1AB4 - x;
                dz = g2->f1ABC - z;
                dx = dx * (D_5817F4 * 0.5);
                dz = dz * (D_5817F4 * 0.5);
                g->f10 = x + dx;
                g->f18 = z + dz;

                g->hC = g2->h1B0C;
                if (g2->b6055 == 0)
                    g->f14 = g->p88->f5C;
                return;
            }
            g->f10 = g2->f1AB4;
            g->f18 = g2->f1ABC;
            g->hC = g2->h1B0C;
            if (g2->b6055 == 0)
                g->f14 = g->p88->f5C;
            break;
        }
        g->bBA = 2;
        break;
    case 2:
        i = g->s5E;
        if (g->b6057 == 0) {
            g->f114 = g->f10;
            g->f118 = g->f18;
            g->f11C = g->f94;
            g->f120 = g->f9C;
            if (g->w70 & 0x40000) {
                g->w70 &= ~0x40000;
                g->w70 |= 0x80000;
            }
        }
        if (g->b1A3B == 4 && (g->w6C & 0x8000))
            g->f14 = 0;
        if (i < g->s1A28) {
            if (no == 5) {
                int lo = g->b1A89, hi = g->b1A88;

                if (i > lo) {
                    if (i < hi) {
                        signed char m = g->b5E38;
                        float t = hi - lo;
                        float x, z;

                        w = g->u4C.w;
                        if (w & 0x20000)
                            m += 2;
                        else if (w & 0x80000)
                            m--;
                        else if (w & 0x40000)
                            m++;
                        x = g->v5E14[m & 3].x / t;
                        z = g->v5E14[m & 3].z / t;
                        g->f10 += x;
                        g->f18 += z;
                        g2->f10 += x;
                        g2->f18 += z;
                    }
                }
            }
        } else {
            g->w2330 = 0;
            if (g->b1A3B == 4) {
                g->sAE = 2;
                g->w50 = 0xB000000;
                g->w0 |= 0x8000000;
            } else if (no == 4 && (h = g->h1A2A) != 0) {
                if (h != 0x7FFF) {
                    g->u4C.s.b4D = 0;
                    g->u4C.s.h4E = h;
                    g->u4C.s.b4C = 0x29;
                    g->w0 |= 0x8000000;
                }
            } else {
                g->u4C.w = 0;
            }
        }
        break;
    }
}
