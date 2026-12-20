/* FUNC 0x4C4D4 0x634 */
/* RODATA 0xA1D08 */
typedef struct {
    unsigned char b0;
    char pad1[3];
    float f4, f8, fC;              /* 0x4 */
} Cmd;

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
    unsigned short h5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x66 - 0x60];
    short s66;                     /* 0x66 */
    char pad68[0x6C - 0x68];
    int w6C;                       /* 0x6C */
    char pad70[0x94 - 0x70];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xA8 - 0xA0];
    float fA8;                     /* 0xA8 */
    char padAC[0xAE - 0xAC];
    short sAE;                     /* 0xAE */
    char padB0[0xBA - 0xB0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xD8 - 0xBB];
    int wD8;                       /* 0xD8 */
    char padDC[0x108 - 0xDC];
    float f108, f10C, f110, f114, f118, f11C, f120; /* 0x108 */
    char pad124[0x1BA - 0x124];
    unsigned char b1BA;            /* 0x1BA */
    char pad1BB[0xEFB - 0x1BB];
    unsigned char bEFB;            /* 0xEFB */
    char padEFC[0x19E0 - 0xEFC];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A28 - 0x19E4];
    short s1A28;                   /* 0x1A28 */
    unsigned short h1A2A;          /* 0x1A2A */
    short s1A2C, s1A2E, s1A30, s1A32, s1A34, s1A36; /* 0x1A2C */
    char pad1A38[0x1A4C - 0x1A38];
    short s1A4C;                   /* 0x1A4C */
    char pad1A4E[0x1A6C - 0x1A4E];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[2];
    signed char b1A70;             /* 0x1A70 */
    char pad1A71[0x1AB4 - 0x1A71];
    float f1AB4, f1AB8, f1ABC;     /* 0x1AB4 */
    char pad1AC0[0x1ACC - 0x1AC0];
    float f1ACC, f1AD0, f1AD4;     /* 0x1ACC */
    float f1AD8, f1ADC, f1AE0;     /* 0x1AD8 */
    char pad1AE4[4];
    int w1AE8;                     /* 0x1AE8 */
    char pad1AEC[0x1AF4 - 0x1AEC];
    int w1AF4;                     /* 0x1AF4 */
    char pad1AF8[0x1B0C - 0x1AF8];
    unsigned short h1B0C;          /* 0x1B0C */
    char pad1B0E[0x2330 - 0x1B0E];
    int w2330;                     /* 0x2330 */
    char pad2334[0x604A - 0x2334];
    short s604A;                   /* 0x604A */
    char pad604C[0x6052 - 0x604C];
    unsigned char b6052;           /* 0x6052 */
    char pad6053[0x61E8 - 0x6053];
    float f61E8, f61EC, f61F0;     /* 0x61E8 */
} Player;

typedef struct {
    char pad0[0xA4];
    float fA4;                     /* 0xA4 */
} Cam;

typedef struct {
    float x, z;
} Vec2;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Cam *D_7515C;
extern float D_5817F4;
extern Vec2 D_58172C;
extern int F_42E60(unsigned short);
extern void F_43BD8(int, int);
extern void player_hits_wall(void);
extern Cmd *F_411CC(unsigned short, unsigned char);
extern void rotate_2d_to_scratch(float, float, int);
extern void F_43E84(short);
extern void *F_43CBC(unsigned char);

/* Go 60 % of the way only; when the player is already in place, take over
   the opponent's speed and stop here.
   The test around this in F_4C4D4 has the same code on both sides. It is
   needed because the original still had the value of D_5817F4 in use when it
   got here: that changes which registers the block before gets. The two sides
   are merged again after that, and the test goes with them, so what it was
   can no longer be read from the code; the one below is a stand-in. */
#define EASE_IN() {               \
    x *= 0.6;                     \
    y *= 0.6;                     \
    z *= 0.6;                     \
    if (g->w0 & 0x20000000) {     \
        g->f1C = g2->f1AD8;       \
        g->f20 = g2->f1ADC;       \
        g->f24 = g2->f1AE0;       \
        g->f10 = g->f10 + x;      \
        g->f14 = y + g2->f1AB8;   \
        g->f18 = g->f18 + z;      \
        return;                   \
    }                             \
    g->s5E = g->s1A36;            \
    g->f58 = g->s1A36;            \
    g->w6C &= ~0x40080000;        \
}

void F_4C4D4(unsigned char no)
{
    int f = g->w6C;

    switch (g->bBA) {
    case 0:
        g->w2330 = 0;
        F_42E60(g->u4C.s.h4E);
        switch (no) {
        case 1:
            g->bEFB = 0;
            F_43BD8(g->w0, g->w6C);
            break;
        case 2:
            g->f1C = 0;
            g->f20 = 0;
            g->f24 = 0;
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
        g->bBA = 1;
        g->w0 |= 0x8000000;
        break;
    case 1:
        switch (no) {
        case 0:
        case 2:
        case 3:
        case 4:
            if (g->s5E < g->s1A36) {
                if (f & 0x8000000)
                    player_hits_wall();
                if (!(g2->w1AE8 & 0x2000) && (f & 0x1000) && g->s5E <= g->s1A4C) {
                    g->w50 = 0x1000000;
                    g->w0 &= ~0x8000000;
                    if (g->w19E0 & 0x800) {
                        g->s1A6C = 0x8000;
                        f |= 0x2000000;
                    } else {
                        f &= ~0x2000000;
                    }
                    g->w6C = f;
                }
                return;
            }
            g->bBA = 2;
            g->w0 &= ~0x10000000;
            break;
        case 1:
            {
                Cmd *p = F_411CC(g->h5C, 0x13);
                float x = g2->f1ACC;
                float z = g2->f1AD4;
                float y;
                int a, b;

                if (p != 0) {
                    x += p->f4;
                    z += p->fC;
                }
                rotate_2d_to_scratch(x, z, g2->h1B0C);
                x = g2->f1AB4 - D_58172C.x;
                z = g2->f1ABC - D_58172C.z;
                rotate_2d_to_scratch(g->f61E8, g->f61F0, g->hC);
                x = x - (g->f10 - D_58172C.x);
                y = g->f61EC - g2->f1AD0;
                z = z - (g->f18 - D_58172C.z);
                x *= D_5817F4;
                y *= D_5817F4;
                z *= D_5817F4;
                if (f & 0x40000000) {
                    if (D_5817F4 != x) {
                        EASE_IN();
                    } else {
                        EASE_IN();
                    }
                }
                a = g->w0;
                b = g2->w1AF4;
                if ((a | b) & 0x20000000) {
                    if (a & b & 0x20000000) {
                        g->f1C = g2->f1AD8;
                        g->f20 = g2->f1ADC;
                        g->f24 = g2->f1AE0;
                        g->f10 = g->f10 + x;
                        g->f14 = y + g2->f1AB8;
                        g->f18 = g->f18 + z;
                        return;
                    }
                    if (!(a & 0x20000000)) {
                        g->bBA = 2;
                        g->s5E = g->s1A36;
                        g->f58 = g->s1A36;
                        g->w6C &= ~0x80000;
                    }
                } else {
                    g->f10 = g2->f1AB4;
                    g->f14 = g2->f1AB8 - g2->fA8 + g->fA8;
                    g->f18 = g2->f1ABC;
                    g->hC = g2->h1B0C;
                    g->bBA = 2;
                }
            }
            break;
        }
    case 2:
        {
            short n;

            if (g->wD8 != 0)
                g->b6052 = 1;
            if (no != 1) {
                if (g->w0 & 0x20000000) {
                    g->f58 = g->s1A36;
                    g->s5E = g->s1A36;
                    return;
                }
            } else {
                g->f1C = 0;
                g->f24 = 0;
                g2->f1C = 0;
                g2->f24 = 0;
            }
            f &= ~0x8000000;
            if (g->w19E0 & 0x20000) {
                f |= 0x20000;
                g->f14 = 0;
            }
            g->w6C = f;
            n = g->b1A70;
            if (f & 0x20000) {
                unsigned char m = g->s604A + n;

                g->s604A = 0;
                m -= m >> 2;
                g->sAE = m;
            } else {
                g->sAE = 0;
                g->s604A = 0;
            }
            if (n == 0) {
                if (!(f & 0x20000)) {
                    g->bBA = 3;
                    return;
                }
            } else {
                F_43E84(n);
                D_7515C->fA4 = 0.15f;
                if (!(f & 0x20000)) {
                    if (g->s66 > 0) {
                        g->u4C.w = 0;
                        g->w0 &= ~0x8000000;
                    } else if (F_43CBC(3) != 0) {
                        g->b1BA = 3;
                        g->bBA = 3;
                    } else {
                        g->w50 = 0xA000371;
                    }
                    return;
                }
            }
            g->bBA = 3;
        }
    case 3:
        {
            int e;

            if (f & 0x20000)
                e = g->s1A28;
            else
                e = g->s1A30;
            if (g->s5E >= e) {
                int h;

                g->w2330 = 0;
                if (f & 0x20000) {
                    g->w50 = 0xB000000;
                } else if (no == 4 && (h = g->h1A2A) != 0) {
                    if (h != 0x7FFF) {
                        g->f114 = g->f10;
                        g->f118 = g->f18;
                        g->f11C = g->f94;
                        g->f120 = g->f9C;
                        g->u4C.s.b4D = 0;
                        g->u4C.s.b4C = 0x29;
                        g->u4C.s.h4E = h;
                        g->bBA = 2;
                    }
                } else {
                    g->u4C.w = 0;
                    g->w0 &= ~0x8000000;
                }
            }
        }
        break;
    }
}
