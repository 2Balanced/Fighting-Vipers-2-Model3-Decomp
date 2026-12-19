/* FUNC 0x67DDC 0x5D4 */
/* RODATA 0xB2190 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 4];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0xA0 - 0x74];
    float fA0;                     /* 0xA0 */
    char padA4[0xB8 - 0xA4];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xE8 - 0xB9];
    int wE8;                       /* 0xE8 */
    char padEC[0xEA8 - 0xEC];
    int wEA8;                      /* 0xEA8 */
    char padEAC[4];
    int wEB0;                      /* 0xEB0 */
    char padEB4[0xEFA - 0xEB4];
    unsigned char bEFA;            /* 0xEFA */
    char padEFB[0xF2C - 0xEFB];
    float fF2C, fF30, fF34;        /* 0xF2C */
    int wF38, wF3C;                /* 0xF38 */
    short sF40, sF42;              /* 0xF40 */
    int wF44;                      /* 0xF44 */
    char padF48[0x1A70 - 0xF48];
    unsigned char b1A70;           /* 0x1A70 */
    char pad1A71[4];
    unsigned char b1A75;           /* 0x1A75 */
    char pad1A76[0x1A90 - 0x1A76];
    int w1A90;                     /* 0x1A90 */
    char pad1A94[0x6068 - 0x1A94];
    float f6068;                   /* 0x6068 */
    char pad606C[4];
    short s6070;                   /* 0x6070 */
} Player;

typedef struct {
    char pad0[0x30];
    float f30, f34, f38;           /* 0x30 */
    float f3C, f40, f44;           /* 0x3C */
    float f48, f4C, f50;           /* 0x48 */
    unsigned int w54;              /* 0x54 */
    unsigned int w58;                      /* 0x58 */
    unsigned int w5C;              /* 0x5C */
    short s60, s62, s64;           /* 0x60 */
    short s66, s68, s6A;           /* 0x66 */
    short s6C, s6E;                /* 0x6C */
} Part;                            /* 0x70 */

register Player *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern int D_581404;
extern const signed char D_B2080[][2];

void F_67E20(Player *p);

void F_67DDC(void)
{
    if (g->w70 & 0x2000000) {
        g->s6070 = 0x6000;
        g->f6068 = 0.1f;
        F_67E20(g);
    }
}

void F_67E20(Player *p)
{
    int f = p->wF44;
    float x;

    if (p->w0 & 2)
        return;
    x = p->fF34;
    p->fA0 = x;
    if (!(f & 4)) {
        p->fA0 = x - p->fF2C;
        f |= 0x14;
    }
    if (!(f & 8)) {
        p->fA0 = p->fA0 - p->fF30;
        f |= 0x28;
    }
    p->wF44 = f;
    p->w0 |= 0x802;
    p->wF38 = p->sF40;
    p->wF3C = p->sF42;
}

void F_67E90(void)
{
    int f = g2->wF44;

    if (!(f & 5) && g2->wF38 > g2->sF40)
        f |= 1;
    if (!(f & 0xA) && g2->wF3C > g2->sF42)
        f |= 2;
    g2->wF44 = f;
}

void F_67F04(void)
{
    signed char k;
    int a, f;

    if (g->wE8 & 1)
        return;
    if ((g->bEFA & 1) && (g->wEB0 & 0x20000008)) {
        F_67E20(g2);
        return;
    }
    k = D_B2080[g->b1A75][0];
    a = g2->w6C;
    if (!(g->w70 & 0x20000000))
        return;
    if (g2->w1A90 & 0x4000000)
        return;
    if (a & 0x40000) {
        if (a & 0x10000000) {
            if (k != 0)
                return;
        } else if (k == 0)
            return;
    }
    if (g2->bB8 == 12 || g2->bB8 == 13)
        k = 2;
    f = g2->wF44;
    switch (k) {
    case 0:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->fA0 -= g2->fF2C;
        f |= 0x14;
        break;
    case 1:
        if (f & 8)
            return;
        if (!(f & 2))
            return;
        g2->fA0 -= g2->fF30;
        f |= 0x28;
        break;
    case 2:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->fA0 -= g2->fF2C;
        g2->fA0 -= g2->fF30;
        f |= 0x3C;
        break;
    }
    if (f & 4) {
        if (f & 8) {
            g2->w0 |= 2;
            g2->w0 |= 0x800;
        }
    }
    g2->wF44 = f;
}

void F_680A0(void)
{
    unsigned char n;
    signed char k;
    int f;

    if (D_581404 <= 0)
        return;
    if (g2->w0 & 2)
        return;
    if (!(g->wE8 & 3))
        return;
    if (!(g2->w0 & 0x4000000)) {
        if (g2->wEA8 == 0)
            return;
        n = g->b1A70;
        k = D_B2080[g->b1A75][1];
        f = g2->wF44;
        if (g2->w6C & 0x40000)
            n += n >> 1;
        if (k == 2)
            n -= n >> 2;
        if (g2->bB8 == 12 || g2->bB8 == 13) {
            if (!(f & 5)) {
                g2->wF38 += n;
                g2->wF3C += n;
            }
        } else {
            if (k != 0) {
                if (!(f & 0xA))
                    g2->wF3C += n;
                if (k == 2 && !(f & 5))
                    g2->wF38 += n;
            } else if (!(f & 5))
                g2->wF38 += n;
        }
    }
    F_67F04();
    F_67E90();
}

signed char F_681BC(signed char a)
{
    unsigned char k = D_B2080[g->b1A75][1];

    switch (k) {
    case 0:
        if (g2->wF44 & 4)
            a += a >> 1;
        break;
    case 1:
        if (g2->wF44 & 8)
            a += a >> 1;
        break;
    case 2:
        if ((g2->wF44 & 0xC) == 0xC)
            a += a >> 1;
        break;
    }
    return a;
}

void F_68248(signed char n, Part *p, int *src)
{
    int zero = 0;

    while ((unsigned int)n-- > 0) {
        p->f30 = p->f34 = p->f38 = zero;
        p->f3C = p->f40 = p->f44 = zero;
        p->s60 = p->s62 = p->s64 = zero;
        p->w54 = p->f48 = p->w58 = zero;
        p->s6E = p->s6C = p->f4C = zero;
        p->s66 = p->s68 = p->s6A = zero;
        p->f50 = p->w5C = zero;
        if (*src != 0)
            p->w54 = 0x10;
        p++;
        src++;
    }
}
