/* FUNC 0x48B04 0x2C */
typedef struct {
    char pad[0x68];
    unsigned short a;   /* 0x68 */
    char pad2[4];       /* 0x6A */
    unsigned short b;   /* 0x6E */
    unsigned short c;   /* 0x70 */
} Sub;

typedef struct {
    char pad[0x8C];
    Sub *sub;           /* 0x8C */
} G;

register G *g asm("r14");

unsigned short F_48B04(int a, int type)
{
    register Sub *s asm("r3");

    s = g->sub;
    if (type & 0x20000000) {
        if (type & 0x40000000)
            return s->c;
        return s->b;
    }
    return s->a;
}
