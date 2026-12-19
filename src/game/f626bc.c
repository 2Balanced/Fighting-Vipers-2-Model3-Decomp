/* FUNC 0x626BC 0x484 */
/* RODATA 0xB1998 */
typedef struct {
    char pad0[0x54];
    unsigned int w54, w58;         /* 0x54 */
    char pad5C[0x74 - 0x5C];
    short s74;                     /* 0x74 */
} Cur;

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0x4C - 0x4];
    unsigned char b4C;             /* 0x4C */
    char pad4D[0x5C - 0x4D];
    unsigned short s5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    unsigned int w6C, w70, w74, w78; /* 0x6C */
    char pad7C[0x90 - 0x7C];
    float f90;                     /* 0x90 */
    char pad94[0x124 - 0x94];
    unsigned int w124;             /* 0x124 */
    char pad128[0x19E0 - 0x128];
    unsigned int w19E0;            /* 0x19E0 */
    char pad19E4[0x1A2E - 0x19E4];
    short s1A2E;                   /* 0x1A2E */
    char pad1A30[0x1A5A - 0x1A30];
    short s1A5A;                   /* 0x1A5A */
    char pad1A5C[0x1A7D - 0x1A5C];
    unsigned char b1A7D, b1A7E, b1A7F; /* 0x1A7D */
    char pad1A80[0x1AB0 - 0x1A80];
    unsigned short s1AB0;          /* 0x1AB0 */
    char pad1AB2[0x6057 - 0x1AB2];
    signed char b6057;             /* 0x6057 */
} Player;

register Cur *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

void F_626BC(void)
{
    unsigned int f, a, w, w2;
    unsigned char c, c2;

    cur->w58 = cur->w54;
    a = g->w0;
    w = g->w6C;
    c = g->b4C;
    f = cur->w54 & 0x408006;
    if (a & 0x20000000)
        f |= 0x80000000;
    if (a & 0x08000000)
        f |= 0x40000000;
    if ((w & 0x28000) == 0x28000)
        f |= 0x20000000;
    if (w & 0x10000)
        f |= 0x10000000;
    if (w & 8)
        f |= 0x08000000;
    if (c == 0x11)
        f |= 0x04000000;
    if (w & 0x800000)
        f |= 0x02000000;
    if (g->w70 & 0xC0000)
        f |= 0x01000000;
    if (a & 0x400000)
        f |= 0x00800000;
    w2 = g2->w6C;
    c2 = g2->b4C;
    if (g->w19E0 & 0x800000) {
        int t = g->s5E, lo = g->b1A7F, hi = g->b1A7D;

        if (t >= lo && t <= hi)
            f |= 0x00200000;
    }
    if (w2 & 0x2000) {
        unsigned int n = g->w124;

        if (!(n & 0x80000000)) {
            if (n != 0)
                f |= 0x00100000;
        }
    }
    if (!(w & 0x80000000))
        f |= 0x00080000;
    else if ((g->w70 & 0x80000) && g->b6057 == 0)
        f |= 0x00080000;
    if ((w & 0x80) || g->s1A5A != 0)
        f |= 0x00040000;
    if ((g->w74 & 0x1000000) && g->f90 < 2.4 && cur->s74 == 0)
        f |= 0x00020000;
    if (g->w78 & 0xC3000000)
        f |= 0x00010000;
    if (g2->s5C != g2->s1AB0) {
        f |= 0x8000;
        f &= ~0x400000;
    }
    if (g2->w19E0 & 0x800000) {
        if (g2->s5E < g2->s1A2E)
            f |= 0x4000;
        else
            f |= 0x80;
    }
    if (w2 & 0x2000)
        f |= 0x2000;
    if (c2 == 0x15 || c2 == 0x20 || c2 == 0x21 || c2 == 0x2F)
        f |= 0x1000;
    if (g2->w0 & 0x20000000)
        f |= 0x800;
    if (w2 & 0x28000)
        f |= 0x400;
    if (w2 & 8)
        f |= 0x200;
    if (c2 == 0x11)
        f |= 0x100;
    if (g->w74 & 0x80000000)
        f |= 0x40;
    if (c2 == 0x28)
        f |= 0x20;
    if (w2 & 0x40000)
        f |= 0x10;
    if ((w & 0x80000000) && !(f & 0x1000000))
        f |= 1;
    cur->w54 = f;
}
