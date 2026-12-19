/* FUNC 0x4F078 0x220 */
/* RODATA 0xA1E70 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 4];
    int w6C;                       /* 0x6C */
    char pad70[0x78 - 0x70];
    int w78;                       /* 0x78 */
    int w7C;                       /* 0x7C */
    char pad80[0x90 - 0x80];
    float f90;                     /* 0x90 */
    char pad94[0x98 - 0x94];
    float f98;                     /* 0x98 */
    char pad9C[0xB2 - 0x9C];
    unsigned short hB2;            /* 0xB2 */
    char padB4[0x1B10 - 0xB4];
    unsigned short h1B10;          /* 0x1B10 */
} G;

register G *g asm("r14");
register G *g2 asm("r15");

static inline int facing(short ang, short hi, short lo)
{
    short d = g->hB2 - ang;
    int v = 0;

    if (d < hi) if (d > lo) {
        d = g2->h1B10 - ang;
        if (d < hi && d > lo)
            v = 0x2000000;
        else {
            d ^= 0x8000;
            if (d < hi && d > lo)
                v = 0x80000000;
        }
    }
    return v;
}

void F_4F078(int a, int f, int c, short ang)
{
    int mode = 0;
    int v;
    float x, y, y2;

    if (!(g->w6C & 0x8000000))
        return;
    if (!((g2->h1B10 - (short)(ang ^ 0x8000) + 0x4000) & 0x8000) && (f & 0x8020000) == 0x8020000) {
        mode = 1;
    } else {
        v = facing(ang, 0x1554, -0x1554);
        if (v < 0)
            mode = (f & 0x80BB000) ? 1 : 2;
    }
    switch (mode) {
    case 1:
        if (f & 0x1B000)
            return;
        if (!(f & 0x8000000))
            return;
        x = g->f90;
        if (x > 1.45)
            return;
        y2 = g2->f98;
        y = g->f98;
        if (y2 < 1.5)
            return;
        if (g->w0 & 0x10000000) {
            if (y < 0.4)
                return;
        } else {
            if (y < 0.5)
                return;
        }
        y -= y2;
        y = __builtin_fabs(y);
        if (y > 1.0)
            return;
        g->w7C = g->w78 = 0x8000;
        break;
    case 2:
        x = g->f90;
        if (x > 1.3)
            return;
        if (g->w0 & 0x10000000)
            return;
        if (g2->w0 & 0x800000)
            return;
        y = g->f98;
        if (y > 2.5)
            return;
        if (y < 1.3)
            return;
        g->w78 |= 0x2000;
        g->w7C |= 0x2000;
        break;
    }
}
