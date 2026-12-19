/* FUNC 0x48150 0x15C */
/* RODATA 0xA1770 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0x5C];
    float f5C;                     /* 0x5C */
} Obj;

typedef struct {
    char pad0[0x88];
    Obj *p88;                      /* 0x88 */
    char pad8C[0xD0 - 0x8C];
    int wD0;                       /* 0xD0 */
    int wD4;                       /* 0xD4 */
    int wD8;                       /* 0xD8 */
    int wDC;
    int wE0;                       /* 0xE0 */
    char padE4[0xB3C - 0xE4];
    float fB3C[32];                /* 0xB3C */
    char padBBC[0xDBC - 0xBBC];
    Vec *pDBC;                     /* 0xDBC */
    char padDC0[0x5FAC - 0xDC0];
    int w5FAC;                     /* 0x5FAC */
    char pad5FB0[0x604E - 0x5FB0];
    unsigned char b604E;           /* 0x604E */
} G;

register G *g asm("r14");

extern float D_5813F8, D_5813FC;

void F_48150(void)
{
    int n = g->w5FAC & 0x20 ? 0x1E : 0x1C;
    Vec *p = g->pDBC;
    float *q = g->fB3C;
    unsigned int bit = 0x80000000;
    int a = 0, b = 0, c = 0;
    float lim = D_5813F8 + 0.07;
    float r, y;
    Obj *o;
    int i;

    for (i = 0; i < n; i++) {
        r = *q;
        o = g->p88;
        y = p->y - r;
        if (p->x + r > lim || p->x - r < -lim || p->z + r > lim || p->z - r < -lim) {
            if (y < -D_5813FC)
                a |= bit;
            if (y < o->f5C)
                b |= bit;
        } else {
            if (y < o->f5C + 0.01)
                c |= bit;
        }
        p++;
        q++;
        bit >>= 1;
    }
    g->wD4 = a;
    g->wE0 = b;
    g->wD0 = c;
    g->wD8 = a | c;
    if (a != 0)
        g->b604E = 1;
    if (c != 0)
        g->b604E = 0;
}
