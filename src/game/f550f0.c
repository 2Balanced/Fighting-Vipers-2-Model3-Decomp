/* FUNC 0x550F0 0x188 */
/* DATA 0x274FE2 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0x18];
    Vec v;                         /* 0x18 */
} Node;

typedef struct {
    char pad0[0x1AE];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0xDBC - 0x1B0];
    Node *node;                    /* 0xDBC */
    char padDC0[0x5D54 - 0xDC0];
    short s5D54;                   /* 0x5D54 */
    char pad5D56[0x5D5C - 0x5D56];
    short s5D5C;                   /* 0x5D5C */
    short s5D5E;                   /* 0x5D5E */
    short s5D60;                   /* 0x5D60 */
    short s5D62;                   /* 0x5D62 */
    unsigned short h5D64;          /* 0x5D64 */
    unsigned short h5D66;          /* 0x5D66 */
} Player;

typedef struct {
    short s0;
    short s2;                      /* 0x2 */
} Out;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern short atan2_angle(float, float);
extern float sqrt_fast(float);
extern short F_55380(unsigned short, unsigned short);

short D_274FE2 = 0;

void F_550F0(int flags, Out *out)
{
    Node *n;
    Vec *p, *q;
    float dx, dy, dz;
    short a, b;
    int c;

    n = g->node;
    p = &n->v;
    n = g2->node;
    q = &n->v;
    dx = q->x - p->x;
    dz = q->z - p->z;
    dy = q->y - p->y;

    a = atan2_angle(-dz, dx);
    dx = sqrt_fast(dx * dx + dz * dz);
    b = atan2_angle(dy, dx);
    c = -a;
    g->s5D5E = g->s1AE + c;
    g->s5D5C = b - 0x4000;
    g->s5D60 = b;
    g->s5D62 = c;
    if (g->s5D5E > 0x2000)
        a = 0x4000;
    else if (g->s5D5E < -0x2000)
        a = 0;
    else
        a = g->s5D5E + 0x2000;
    if (g->s5D5C > 0x2000)
        b = 0x4000;
    else if (g->s5D5C < -0x2000)
        b = 0;
    else
        b -= 0x2000;
    if (flags & 0x400) {
        a = F_55380(g->h5D64, a);
        b = F_55380(g->h5D66, b);
    }
    g->h5D64 = a;
    g->h5D66 = b;
    out->s2 = g->s5D54 = b + (short)(D_274FE2 - 0x2000);
}
