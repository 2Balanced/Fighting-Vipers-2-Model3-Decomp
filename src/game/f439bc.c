/* FUNC 0x439BC 0x8C */
typedef struct {
    short op;               /* 0x0 */
    short type;             /* 0x2 */
    int flags;              /* 0x4 */
    short x;                /* 0x8 */
    short y;                /* 0xA */
} Cmd;

typedef struct {
    char pad0[0x1A00];
    int w1A00;              /* 0x1A00 */
    char pad1[0x1A44 - 0x1A04];
    short s1A44;            /* 0x1A44 */
    short s1A46;            /* 0x1A46 */
    short s1A48;            /* 0x1A48 */
    short s1A4A;            /* 0x1A4A */
    char pad2[0x6059 - 0x1A4C];
    signed char b6059;      /* 0x6059 */
    signed char b605A;      /* 0x605A */
} G;

typedef struct {
    char pad0[0x1AEC];
    int w1AEC;              /* 0x1AEC */
} H;

register G *g asm("r14");
register H *h asm("r15");

Cmd *F_439BC(Cmd *p)
{
    int f;
    short x, y, m;

    f = p->flags;
    if (h->w1AEC & 0x200)
        f = 0x68000002;
    g->w1A00 = f;
    g->s1A44 = p->type;
    x = p->x;
    y = p->y;
    g->s1A46 = x;
    if (x < y)
        m = x;
    else
        m = y;
    g->s1A48 = g->b605A = m;
    g->s1A4A = g->b6059 = m - 5;
    return p + 1;
}
