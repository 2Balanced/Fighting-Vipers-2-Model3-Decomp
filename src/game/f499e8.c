/* FUNC 0x499E8 0x2EC */
/* RODATA 0xA1B28 */
/* DATA 0x2749DC */
typedef struct {
    char pad0[0x1E];
    unsigned short h1E;            /* 0x1E */
    char pad20[0x2E - 0x20];
    unsigned short h2E;            /* 0x2E */
} Chara;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x1C - 4];
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x4C - 0x28];
    union {
        int w;
        struct {
            unsigned char b0, b1;
            unsigned short h2;
        } s;
    } u4C;                         /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x8C - 0x70];
    Chara *p8C;                    /* 0x8C */
    char pad90[0xAE - 0x90];
    short sAE;                     /* 0xAE */
    char padB0[0xB4 - 0xB0];
    unsigned short hB4;            /* 0xB4 */
    char padB6[0xBA - 0xB6];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xF8 - 0xBB];
    float fF8, fFC, f100;          /* 0xF8 */
    float f104;                    /* 0x104 */
    float f108, f10C, f110;        /* 0x108 */
    char pad114[0x1AA - 0x114];
    short s1AA;                    /* 0x1AA */
    char pad1AC[2];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0xE98 - 0x1B0];
    int wE98;                      /* 0xE98 */
    char padE9C[0xEB8 - 0xE9C];
    int wEB8;                      /* 0xEB8 */
    float fEBC, fEC0;              /* 0xEBC */
    char padEC4[0x1A2C - 0xEC4];
    short s1A2C, s1A2E, s1A30;     /* 0x1A2C */
    char pad1A32[0x1AF8 - 0x1A32];
    int w1AF8;                     /* 0x1AF8 */
    char pad1AFC[0x1B14 - 0x1AFC];
    short s1B14;                   /* 0x1B14 */
    char pad1B16[0x5DCC - 0x1B16];
    int w5DCC;                     /* 0x5DCC */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_A1A28[];
extern float cos_angle(int), sin_angle(int);
extern int F_42E38(unsigned short);
extern unsigned char F_43D18(void);

float D_2749DC = 0.12;

void F_499E8(void)
{
    float zero = 0;
    int *p = &g->u4C.w;
    short n, a, b, t;
    unsigned char st;
    int f;
    double step;

    if ((g->wE98 & D_A1A28[(g->s1AE >> 12) & 0xF]) && (*p & 0x20000)) {
        float c, s;

        *p &= ~0x20000;
        c = sin_angle(g2->hB4);
        s = cos_angle(g2->hB4);
        g2->wEB8 = 0xC;
        g2->fEBC = -c * D_2749DC;
        g2->fEC0 = s * D_2749DC;
    }
    n = g->sAE;
    st = g->bBA;
    step = 1.0;
    n--;
    if (n < 0)
        n = 0;
    g->sAE = n;
    g->f104 += step;
    switch (st) {
    case 0: {
        Chara *q = g->p8C;
        unsigned short id = g->u4C.s.h2;

        g->w0 |= 0x8000000;
        g->f108 = (g->f1C = g->fF8) * 14.0;
        g->f110 = (g->f24 = g->f100) * 14.0;
        if (id == 0) {
            if (g->w5DCC & 2)
                id = q->h1E;
            else
                id = q->h2E;
        }
        F_42E38(id);
        g->f58 = g->s1A2C;
        g->bBA = ++st;
        g->w6C |= 0x80000000;
        g->s5E = g->s1A2C;
    }
    case 1:
        t = g->s1A2E;
        t--;
        if (t > g->s5E)
            return;
        g->bBA = ++st;
    case 2:
        a = g->s5E;
        b = g->s1A30;
        a--;
        b -= n;
        if (a < b || a >= g->s1A30) {
            g->bBA = ++st;
        } else {
            step = 0.5;
            g->f58 -= step;
            g->s5E = g->f58;
            break;
        }
    case 3:
        if (n == 0) {
            g->w0 &= ~0x8000000;
            g->u4C.w = 0;
            g->f108 = 0;
            g->f110 = 0;
            g->w6C &= 0x7FFFFFFF;
        }
        break;
    }
    if (g->s1B14 != g->s1AA) {
        f = g2->w1AF8;
        if (f & 0xC0000000) {
            if (!(g->w6C & 0x10000000) || !(f & 0x20000000)) {
                if (F_43D18()) {
                    g->bBA = 3;
                    g->u4C.w |= 0x10000;
                }
            }
        }
    }
}
