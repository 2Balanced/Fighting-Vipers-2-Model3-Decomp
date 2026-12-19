/* FUNC 0x438B0 0xF4 */
/* RODATA 0xA1578 */
typedef struct {
    char pad0[2];
    unsigned char b2, b3;          /* 0x2 */
    float f4, f8, fC;              /* 0x4 */
} Rec;                             /* 0x10 */

typedef struct {
    char pad0[0x90];
    float f90;                     /* 0x90 */
    char pad94[0x1A70 - 0x94];
    unsigned char b1A70;           /* 0x1A70 */
} Player;

register Player *g asm("r14");

Rec *F_438B0(Rec *p)
{
    float hi = p->f4, lo = p->f8, mid, x, t;
    unsigned char a = p->b2;
    unsigned char m = p->b3;
    unsigned char b = g->b1A70;
    unsigned char n = b;

    mid = p->fC;
    x = g->f90;
    if (hi < lo) {
        b = a;
        a = n;
        t = hi;
        hi = lo;
        lo = t;
    }
    if (x < lo) {
        g->b1A70 = a;
    } else if (x > hi) {
        g->b1A70 = b;
    } else {
        if (m != 0) {
            if (mid > x) {
                b = m;
                hi = mid;
            } else {
                a = m;
                lo = mid;
            }
        }
        g->b1A70 = a + (b - a) * (x - lo) / (hi - lo);
    }
    return p + 1;
}
