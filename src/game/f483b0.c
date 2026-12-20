/* FUNC 0x483B0 0x1AC */
/* RODATA 0xA17B0 */
/* DATA 0x274994 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x54 - 4];
    float f54, f58;                /* 0x54 */
    char pad5C[0x94 - 0x5C];
    int w94;                       /* 0x94 */
    char pad98[0xC0 - 0x98];
    int wC0;                       /* 0xC0 */
    char padC4[0xD9 - 0xC4];
    unsigned char bD9;             /* 0xD9 */
} Obj;

typedef struct {
    float a, b;
} Pair;

typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    char pad70[0x90 - 0x70];
    float f90;                     /* 0x90 */
    char pad94[0xDF0 - 0x94];
    Pair uDF0, uDF8;               /* 0xDF0 */
    char padE00[0x19E0 - 0xE00];
    int w19E0;                     /* 0x19E0 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_4855C(Player *, Pair *, float);

float D_274994 = 0.012;
float D_274998 = 0.05;

void F_483B0(void)
{
    int f = g->w6C | g2->w6C;
    float v, x, y, ax, ay;

    cur->bD9 = 0;
    if (cur->w0 & 0x20)
        return;
    if (cur->w94 > 0)
        return;
    if (cur->wC0 != 0)
        return;
    if ((g->w19E0 & 0x802000) && (g->w6C & 0x20000000))
        return;
    if ((g2->w19E0 & 0x802000) && (g2->w6C & 0x20000000))
        return;
    v = D_274994 * (g->f90 > 2.0 ? 2.0 : g->f90);
    x = cur->f54;
    y = cur->f58;
    ax = __builtin_fabs(x);
    ay = __builtin_fabs(y);
    if (f & 0x800000)
        v *= 0.25;
    if (ax < ay) {
        if (ax < D_274998)
            return;
        if (x < 0)
            v = -v;
        F_4855C(g, &g->uDF0, -v);
        F_4855C(g2, &g2->uDF0, v);
        cur->bD9 = 1;
    } else {
        if (ay < D_274998)
            return;
        if (y < 0)
            v = -v;
        F_4855C(g, &g->uDF8, -v);
        F_4855C(g2, &g2->uDF8, v);
        cur->bD9 = 2;
    }
}
