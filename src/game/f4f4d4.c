/* FUNC 0x4F4D4 0xF0 */
typedef struct {
    char pad0[1];
    signed char b1;                 /* 0x1 */
    char pad2[2];
    unsigned short w4;              /* 0x4 */
} Rec;

typedef struct {
    int w0;                         /* 0x0 */
    char pad4[0x4A];
    unsigned short w4E;             /* 0x4E */
    unsigned char b50;              /* 0x50 */
    unsigned char b51;              /* 0x51 */
    short s52;                      /* 0x52 */
    char pad54[0x1A64];
    float f1AB8;                    /* 0x1AB8 */
} S1;

typedef struct {
    int w0;                         /* 0x0 */
    char pad4[0x10];
    float f14;                      /* 0x14 */
    char pad18[0x38];
    unsigned char b50;              /* 0x50 */
    unsigned char b51;              /* 0x51 */
    short s52;                      /* 0x52 */
    char pad54[0x18];
    int w6C;                        /* 0x6C */
    char pad70[0x1A00];
    signed char b1A70;              /* 0x1A70 */
} G;

register G *g asm("r14");
register S1 *s1 asm("r15");

extern Rec *F_411CC(unsigned short, int);
extern void F_43C1C(int, int);

void F_4F4D4(void)
{
    unsigned short v;
    Rec *p;
    signed char s;
    unsigned short h;

    v = s1->w4E;
    p = F_411CC(v, 5);
    s = p->b1;
    h = p->w4;
    if (v & 0x8000)
        h ^= 0x8000;
    g->b50 = 0xd;
    g->b51 = 0;
    g->s52 = h;
    s1->b50 = 0xc;
    s1->b51 = 0;
    s1->s52 = v;
    g->f14 = s1->f1AB8;
    F_43C1C(g->w0, g->w6C);
    if (s != 0)
        s = (g->b1A70 >> 1) + s;
    g->b1A70 = s;
    g->w6C &= ~0x400;
    s1->w0 &= ~0x8000000;
    if (s1->w0 & 0x200000)
        g->w0 |= 0x2000000;
    else
        g->w0 &= ~0x2000000;
}
