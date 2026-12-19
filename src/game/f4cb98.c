/* FUNC 0x4CB98 0x144 */
/* RODATA 0xA1D28 */
typedef struct {
    char pad0[0x4C];
    unsigned char b4C;             /* 0x4C */
    unsigned char b4D;             /* 0x4D */
    short s4E;                     /* 0x4E */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[0x5E - 0x5C];
    short s5E;                     /* 0x5E */
    char pad60[0x64 - 0x60];
    unsigned short s64;            /* 0x64 */
    char pad66[0x6C - 0x66];
    int w6C;                       /* 0x6C */
    char pad70[0xBA - 0x70];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x19E - 0xBB];
    unsigned short s19E;           /* 0x19E */
    char pad1A0[0x1A3C - 0x1A0];
    short s1A3C;                   /* 0x1A3C */
    char pad1A3E[0x1A70 - 0x1A3E];
    signed char b1A70;             /* 0x1A70 */
    char pad1A71[0x1B08 - 0x1A71];
    unsigned short s1B08;          /* 0x1B08 */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

extern void F_4BF94(int);

void F_4CB98(void)
{
    unsigned short v;

    if (g2->b4C != 0xD) {
        short a = g->s64 + 1;
        short b = a + (g->s19E - g2->s1B08);
        short n;
        short lim = g->s1A3C;

        if (b < 1)
            b = 1;
        n = (lim - 1) * a / b;
        g->s5E = n;
        g->f58 = n;
        if (n < lim)
            return;
    }
    v = g->b1A70;
    g->bBA = 0;
    g->b4C = 0xC;
    g->b4D = 0;
    g->s4E = 0;
    g->s5E = g->s1A3C;
    g->f58 = g->s1A3C;
    g->w6C |= 0x2000;
    if (v != 0)
        v += (signed char)(g2->b1A70 >> 1);
    g2->b1A70 = v;
    F_4BF94(3);
}
