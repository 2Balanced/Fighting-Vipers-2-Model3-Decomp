/* FUNC 0x46A60 0x508 */
/* RODATA 0xA16C0 */
/* DATA 0x274930 */
typedef struct {
    float x, y, z;                 /* 0x0 */
} Vec;

typedef struct {
    char pad0[0x10];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x70 - 0x1C];
    unsigned int w70;              /* 0x70 */
    char pad74[0x94 - 0x74];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xB3C - 0xA0];
    float fB3C[32];                /* 0xB3C */
    char padBBC[0xDBC - 0xBBC];
    Vec *pDBC;                     /* 0xDBC */
    char padDC0[0xDE4 - 0xDC0];
    float fDE4, fDE8, fDEC;        /* 0xDE4 */
    char padDF0[0xE20 - 0xDF0];
    float fE20, fE24, fE28, fE2C;  /* 0xE20 */
    char padE30[0xE38 - 0xE30];
    Vec vE38[4];                   /* 0xE38 */
    char padE68[0xE8C - 0xE68];
    unsigned int wE8C, wE90, wE94, wE98, wE9C;    /* 0xE8C */
} Player;

extern float D_274960, D_5813F8;
extern void F_46F68(Vec *);
extern float F_47350(float, float, float), F_47384(float, float);

float D_274930 = 0.005;
float D_274934 = 0.15;
float D_274938 = 0.7;

void F_46A60(Player *p)
{
    float px, pz, mx, mz, d0, d1, d2, d3, x, z, r;
    float a, b, t, aa, ab;
    Vec *bone = p->pDBC, *v, *c;
    float *rad;
    unsigned int m, m0, m1, m2;
    int i;

    d0 = d1 = d2 = d3 = 100.0f;
    px = 0;
    pz = 0;
    mx = 0;
    mz = 0;
    p->wE8C = 0;
    p->wE90 = 0;
    p->wE94 = 0;
    p->wE98 = 0;
    rad = p->fB3C;
    for (i = 0; i < 28; i++, bone++, rad++) {
        x = bone->x;
        z = bone->z;
        r = *rad;
        a = F_47384(x, r);
        b = F_47384(z, r);
        aa = __builtin_fabs(a);
        ab = __builtin_fabs(b);
        if (aa > mx) {
            px = a;
            mx = aa;
        }
        if (ab > mz) {
            pz = b;
            mz = ab;
        }
        t = F_47350(z, r, -D_5813F8);
        if (t < d0)
            d0 = t;
        t = F_47350(x, r, D_5813F8);
        if (t < d1)
            d1 = t;
        t = F_47350(z, r, D_5813F8);
        if (t < d2)
            d2 = t;
        t = F_47350(x, r, -D_5813F8);
        if (t < d3)
            d3 = t;
    }
    if (mx > D_274960 - D_5813F8)
        D_274960 = mx + D_5813F8;
    if (mz > D_274960 - D_5813F8)
        D_274960 = mz + D_5813F8;
    if (!(p->w70 & 0x400000)) {
        p->fDE4 = px;
        p->fDEC = pz;
    } else {
        if (p->f94 > D_5813F8) {
            p->f10 -= p->f94 - D_5813F8;
            p->f94 = D_5813F8;
        }
        if (p->f94 < -D_5813F8) {
            p->f10 -= p->f94 + D_5813F8;
            p->f94 = -D_5813F8;
        }
        if (p->f9C > D_5813F8) {
            p->f18 -= p->f9C - D_5813F8;
            p->f9C = D_5813F8;
        }
        if (p->f9C < -D_5813F8) {
            p->f18 -= p->f9C + D_5813F8;
            p->f9C = -D_5813F8;
        }
    }
    p->fE20 = d0;
    p->fE24 = d1;
    p->fE28 = d2;
    p->fE2C = d3;
    m0 = 0;
    if (d0 < D_274930)
        m0 |= 1;
    if (d1 < D_274930)
        m0 |= 2;
    if (d2 < D_274930)
        m0 |= 4;
    if (d3 < D_274930)
        m0 |= 8;
    p->wE8C = p->wE90 = m0;
    m1 = 0;
    if (d0 < D_274934)
        m1 |= 1;
    if (d1 < D_274934)
        m1 |= 2;
    if (d2 < D_274934)
        m1 |= 4;
    if (d3 < D_274934)
        m1 |= 8;
    p->wE98 = m1;
    m2 = 0;
    if (d0 < D_274938)
        m2 |= 1;
    if (d1 < D_274938)
        m2 |= 2;
    if (d2 < D_274938)
        m2 |= 4;
    if (d3 < D_274938)
        m2 |= 8;
    p->wE9C = m2;
    m = p->wE90;
    v = &p->vE38[0];
    if (m & 1) {
        c = &p->pDBC[13];
        v->x = c->x;
        v->y = c->y;
        v->z = -D_5813F8;
    } else {
        F_46F68(v);
    }
    v = &p->vE38[1];
    if (m & 2) {
        c = &p->pDBC[13];
        v->x = D_5813F8;
        v->y = c->y;
        v->z = c->z;
    } else {
        F_46F68(v);
    }
    v = &p->vE38[2];
    if (m & 4) {
        c = &p->pDBC[13];
        v->x = c->x;
        v->y = c->y;
        v->z = D_5813F8;
    } else {
        F_46F68(v);
    }
    v = &p->vE38[3];
    if (m & 8) {
        c = &p->pDBC[13];
        v->x = -D_5813F8;
        v->y = c->y;
        v->z = c->z;
    } else {
        F_46F68(v);
    }
}
