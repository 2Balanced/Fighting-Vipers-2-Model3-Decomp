/* FUNC 0x6845C 0x30C */
/* RODATA 0xB21B8 */
typedef struct {
    char pad0[0x30];
    float f30, f34, f38;           /* 0x30 */
    float f3C, f40, f44;           /* 0x3C */
    float f48, f4C, f50;           /* 0x48 */
    unsigned int w54;              /* 0x54 */
    unsigned int w58;              /* 0x58 */
    unsigned int w5C;              /* 0x5C */
    short s60, s62, s64;           /* 0x60 */
    short s66, s68, s6A;           /* 0x66 */
    short s6C, s6E;                /* 0x6C */
} Part;                            /* 0x70 */

typedef struct {
    int w0, w4, w8;                /* 0x0 */
    float fC, f10, f14;            /* 0xC */
    unsigned short h18, h1A, h1C, h1E, h20, h22; /* 0x18 */
} Src;

typedef struct {
    char pad0[0x94];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xB8 - 0xA0];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
    Part parts[24];                /* 0xF48 */
    char b19C8;                    /* 0x19C8 */
    unsigned char b19C9, b19CA;    /* 0x19C9 */
    float f19CC, f19D0, f19D4, f19D8; /* 0x19CC */
} Player;

register Player *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern const unsigned short D_B2094[];
extern Src **D_862A4[];
extern void F_688D0(Part *);
extern void F_690F0(void);

void F_6845C(void)
{
    Part *p = g->parts;
    Src **tab = D_862A4[g->bB8];
    signed char n;
    float x, y, z;
    int zero;

    if (g->wF44 & 0x10) {
        n = g->wF44 & 0x20 ? 0x18 : 0xE;
    } else if (g->wF44 & 0x20) {
        n = 0xA;
        tab += 14;
        p += 10;
    } else
        return;
    x = g->f94;
    y = g->f98;
    z = g->f9C;
    g->b19CA = 0;
    g->b19C9 = 1;
    g->wF44 &= ~0x30;
    g->f19CC = x;
    g->f19D0 = y;
    g->f19D4 = z;
    g->f19D8 = 0;
    g->b19C8 = (int)(x + y - z * 23671.0f) & 0x1F;
    while ((unsigned int)n-- > 0) {
        Src *s = *tab;

        if (s != 0) {
            p->f30 = x;
            p->f34 = y;
            p->f38 = z;
            p->w54 = s->w8 | 1;
            p->f48 = s->fC;
            p->w58 = s->w0;
            p->w5C = s->w4;
            p->s6E = 0;
            p->s6C = D_B2094[n & 0xF];
            p->f4C = s->f10;
            p->f50 = s->f14;
            p->s60 = s->h18;
            p->s62 = s->h1A;
            p->s64 = s->h1C;
            p->s66 = s->h1E;
            p->s68 = s->h20;
            p->s6A = s->h22;
            F_688D0(p);
        } else {
            zero = 0;
            p->f30 = p->f34 = p->f38 = zero;
            p->f3C = p->f40 = p->f44 = zero;
            p->s60 = p->s62 = p->s64 = zero;
            p->w54 = p->f48 = p->w58 = zero;
            p->s6E = p->s6C = p->f4C = zero;
            p->s66 = p->s68 = p->s6A = zero;
            p->f50 = p->w5C = zero;
        }
        p++;
        tab++;
    }
    if (g->bB8 == 4)
        F_690F0();
}
