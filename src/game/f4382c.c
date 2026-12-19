/* FUNC 0x4382C 0x4C */
typedef struct {
    char pad[2];
    unsigned short t;      /* 0x2 */
    int a;                 /* 0x4 */
    int b;                 /* 0x8 */
} Rec;

typedef struct {
    unsigned int flags;    /* 0x0 */
    char pad4[0x19E8];
    unsigned int mask;     /* 0x19EC */
    char pad19F0[4];
    unsigned int val;      /* 0x19F4 */
    char pad19F8[0x48];
    unsigned short s;      /* 0x1A40 */
} G;

register G *g asm("r14");

Rec *F_4382C(Rec *r)
{
    unsigned int v = r->a;

    if (g->flags & 0x02000000)
        v ^= 0x80000000;
    g->mask |= v;
    g->val = r->b;
    g->s = r->t;
    return r + 1;
}
