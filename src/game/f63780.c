/* FUNC 0x63780 0x78 */
typedef struct {
    char pad[0x6C];
    unsigned int flags;          /* 0x6C */
    char pad2[0xB2 - 0x70];
    unsigned short a;            /* 0xB2 */
    unsigned short b;            /* 0xB4 */
} G;

register G *g asm("r14");
extern void F_62F50(int, int);

void F_63780(unsigned int x)
{
    short d;

    if (x & 0x1000040)
        return;
    if (g->flags & 4)
        return;
    d = (short)(g->a - g->b);
    if ((unsigned short)(d + 0x1553) <= 0x2aa6)
        return;
    if ((unsigned short)(d + 0x6aa3) > 0xd546)
        return;
    F_62F50(x, 0xe);
}
