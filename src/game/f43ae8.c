/* FUNC 0x43AE8 0xD4 */
typedef struct {
    int pad0;                       /* 0x0 */
    unsigned int mask;              /* 0x4 */
    short v[7];                     /* 0x8 */
    char pad16[0x20 - 0x16];
} Entry;                            /* 0x20 */

typedef struct {
    char pad0[0x1A70];
    signed char b1A70;              /* 0x1A70 */
    char pad1A71[0x1B18 - 0x1A71];
    Entry tab[64];                  /* 0x1B18 */
    char pad2318[0x231B - 0x2318];
    signed char b231B;              /* 0x231B */
} G;

typedef struct {
    char pad0[3];
    unsigned char b3;               /* 0x3 */
    short x0;                       /* 0x4 */
    short y0;                       /* 0x6 */
    short x1;                       /* 0x8 */
    short y1;                       /* 0xA */
} Rec;                              /* 0xC */

register G *g asm("r14");

Rec *F_43AE8(Rec *p)
{
    Entry *e;
    unsigned int mask, m;
    short *q;
    short v;
    short r;
    short a, b, c, d;
    unsigned char i;

    e = &g->tab[(g->b231B - 1) & 0x3F];
    m = e->mask;
    mask = p->b3 & m;
    q = e->v;
    v = (mask & 1) ? *q : 0;
    q++;
    for (i = 1; i <= 6; i++) {
        mask >>= 1;
        if (mask & 1) {
            if (*q > v)
                v = *q;
        }
        q++;
    }

    a = p->x0;
    c = p->x1;
    b = p->y0;
    d = p->y1;
    if (v <= a)
        r = b;
    else if (v >= c)
        r = d;
    else
        r = b + (d - b) * (v - a) / (c - a);

    g->b1A70 = r;
    return p + 1;
}
