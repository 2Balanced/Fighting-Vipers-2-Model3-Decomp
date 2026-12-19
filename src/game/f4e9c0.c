/* FUNC 0x4E9C0 0xA0 */
typedef struct {
    char pad[0x6C];
    int w6c;                      /* 0x6C */
    char pad1[0xB2 - 0x70];
    short s_b2;                   /* 0xB2 */
    char pad2[0x1AE - 0xB4];
    short s_1ae;                  /* 0x1AE */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

int F_4E9C0(int a, short b)
{
    short v, w;
    unsigned short x;

    v = g->s_b2;
    w = g2->s_b2;
    if ((g->w6c & 0x8000) || ((g->w6c & 0x20100) == 0x20100))
        v = g->s_1ae;

    x = b - v - 0x555d;
    if (x <= 0x554e)
        a |= 0x80000000;

    if ((short)(b - w + 0x4000) >= 0)
        a |= 0x40000000;

    x = v - b + 0x1553;
    if (x <= 0x2aa6)
        a |= 0x800000;

    return a;
}
