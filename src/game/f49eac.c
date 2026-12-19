/* FUNC 0x49EAC 0x1D8 */
/* RODATA 0xA1B70 */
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
    char pad70[0xAE - 0x70];
    short sAE;                     /* 0xAE */
    char padB0[0xBA - 0xB0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xF8 - 0xBB];
    float fF8, fFC, f100;          /* 0xF8 */
    float f104;                    /* 0x104 */
    float f108, f10C, f110;        /* 0x108 */
    char pad114[0x1A2E - 0x114];
    short s1A2E, s1A30;            /* 0x1A2E */
    char pad1A32[0x2338 - 0x1A32];
    int w2338;                     /* 0x2338 */
} Player;

register Player *g asm("r14");

extern int F_42E60(unsigned short);

void F_49EAC(void)
{
    float zero = 0;
    short n = g->sAE;
    unsigned char st;
    int f;
    unsigned short id;
    short a, b, t;

    g->f104 += 1.0;
    if (n != 0)
        n--;
    g->sAE = n;
    st = g->bBA;
    switch (st) {
    case 0:
        g->w0 |= 0x8000000;
        g->w2338 = 0;
        if (g->u4C.s.b1 != 1) {
            float x = g->fF8;
            float z = g->f100;

            g->f1C = x;
            g->f24 = z;
            g->f108 = x * 8.0;
            g->f110 = z * 8.0;
        }
        id = g->u4C.s.h2;
        if (id != 0xFFFF)
            F_42E60(id);
        g->bBA = ++st;
    case 1:
        t = g->s1A2E;
        t--;
        if (t > g->s5E)
            break;
        g->bBA = ++st;
    case 2:
        a = g->s1A2E;
        b = g->s1A30;
        a--;
        b -= n;
        if (a < b || a >= g->s1A30) {
            g->bBA = ++st;
            g->w0 &= ~0x8000000;
        } else {
            g->f58 -= 0.5;
            g->s5E = g->f58;
            break;
        }
    case 3:
        if (n > 0)
            break;
        f = g->w6C;
        g->u4C.w = 0;
        g->f108 = 0;
        g->f110 = 0;
        if (!(f & 0x80)) {
            f &= 0x7FFFFFFF;
            g->w6C = f;
        }
        break;
    }
}
