/* FUNC 0x43E84 0x158 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x66 - 4];
    short s66;                     /* 0x66 */
    char pad68[0x6C - 0x68];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0xE8 - 0x74];
    int wE8;                       /* 0xE8 */
    char padEC[0x1A76 - 0xEC];
    unsigned char b1A76;           /* 0x1A76 */
    char pad1A77[0x5DD2 - 0x1A77];
    unsigned char b5DD2;           /* 0x5DD2 */
    unsigned char b5DD3;           /* 0x5DD3 */
    char pad5DD4[0x6038 - 0x5DD4];
    short s6038;                   /* 0x6038 */
    char pad603A[0x6040 - 0x603A];
    short s6040;          /* 0x6040 */
    char pad6042[0x6053 - 0x6042];
    unsigned char b6053;  /* 0x6053 */
    unsigned char b6054;  /* 0x6054 */
    unsigned char b6055;  /* 0x6055 */
    char pad6056[0x6064 - 0x6056];
    int w6064;                     /* 0x6064 */
    char pad6068[0x6074 - 0x6068];
    short s6074;          /* 0x6074 */
    unsigned char b6076;           /* 0x6076 */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

extern int D_11F04C, D_58FD4C, D_581404;

void F_43E84(short d)
{
    short n, old;

    g->b5DD2 = g2->b1A76;
    if (g->w0 & 0x4000000)
        return;
    if (D_11F04C & 2)
        return;
    n = g->s66;
    g->s6038 = d;
    old = g->s66;
    if (D_58FD4C & 0x30030C00)
        return;
    if (D_581404 == 0)
        return;
    g->s6040 += d;
    n -= d;
    if (g2->s6074 != 0) {
        n -= g2->s6074;
        g->s6040 += g2->s6074;
        g2->b6076 = 0;
        g->b6076 = 0;
        g2->s6074 = 0;
        g->s6074 = 0;
    }
    if (n <= 0) {
        n = 0;
        g->w0 |= 0x4000000;
        if ((g2->w70 & 8) && (g2->wE8 & 2))
            g2->b5DD3 |= 1;
        else
            g2->b5DD3 &= ~1;
    }
    g->s66 = n;
    n = old - n;
    if (g2->wE8 & 0xE) {
        if (g->b6053 > g->b6054)
            g2->w6064 += n * (g->b6053 + 1);
        else
            g2->w6064 += n * (g->b6054 + 1);
    } else if (g->w6C & 0x1000)
        g2->w6064 += n * (g->b6055 + 1);
}
