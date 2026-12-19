/* FUNC 0x4EEDC 0x158 */
/* RODATA 0xA1E68 */
typedef struct {
    char pad0[0xB2];
    short sB2;                     /* 0xB2 */
    short sB4;                     /* 0xB4 */
    char padB6[0x5E34 - 0xB6];
    signed char b5E34;             /* 0x5E34 */
    signed char b5E35;             /* 0x5E35 */
    signed char b5E36;             /* 0x5E36 */
    signed char b5E37;             /* 0x5E37 */
} G;

register G *g asm("r14");

extern int F_4F034(G *, signed char *, int, int, unsigned int, float);

int F_4EEDC(int x, int f, int w)
{
    short d = g->sB2;
    short e = g->sB4;
    int r = 0;
    unsigned int a;

    g->b5E36 = g->b5E37 = g->b5E35 = g->b5E34 = -1;
    a = d & 0x3FFF;
    if (a > 0xFFF) {
        if (a <= 0x3000)
            return f;
    }
    r = F_4F034(g, &g->b5E34, r, 0x80, d, 1.4f);
    r = F_4F034(g, &g->b5E35, r, 0x40, d - 0x8000, 1.2f);
    r = F_4F034(g, &g->b5E36, r, 0x10, d + 0x4000, 1.4f);
    f |= F_4F034(g, &g->b5E37, r, 0x20, d - 0x4000, 1.4f);
    if (f & 0xF0) {
        if ((unsigned short)(d - e + 0xFFF) <= 0x1FFE) {
            if ((f | w) < 0)
                f |= 8;
            else if ((f | w) & 0x40000000)
                f |= 4;
            else if ((f | w) & 0x2000000)
                f |= 2;
        }
    }
    return f;
}
