/* FUNC 0x455D4 0x6F0 */
/* RODATA 0xA1660 */
/* DATA 0x27493C */
/* Hit tests between the two players: each body part is a sphere (position and radius), and every
   pair of parts that overlaps sets a bit in the 32x32 table of its kind. The functions are in one
   file because they share one .rodata section: F_45BDC's double 0.0 is aligned to 8 bytes from the
   start of F_455D4's constant at 0xA1660. */
typedef struct {
    float x, y, z;
} Vec;                             /* 0xC */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x74 - 0x4];
    float f74, f78, f7C, f80;      /* 0x74: deepest overlap, its sum, f74 per kind */
    int w84, w88, w8C, w90;        /* 0x84: overlaps, their sum, w84 per kind */
    int w94;                       /* 0x94 */
} Obj;

typedef struct {
    char pad0[0x5E];
    short h5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    unsigned int w6C;              /* 0x6C */
    char pad70[0xABC - 0x70];
    float fABC[32];                /* 0xABC */
    float fB3C[32];                /* 0xB3C */
    float fBBC[32];                /* 0xBBC: radius of each part */
    unsigned int wC3C[3][32];      /* 0xC3C: per kind and part, the other player's parts it touches */
    Vec *pDBC;                     /* 0xDBC */
    char padDC0[0xDCC - 0xDC0];
    Vec *pDCC;                     /* 0xDCC */
    char padDD0[0xE08 - 0xDD0];
    Vec vE08, vE14;                /* 0xE08 */
    char padE20[0xE6C - 0xE20];
    unsigned int wE6C, wE70;       /* 0xE6C: parts hit, the same from the frame before */
    char padE74[0xE78 - 0xE74];
    int wE78;                      /* 0xE78 */
    unsigned int wE7C;             /* 0xE7C */
    char padE80[0xEA4 - 0xE80];
    unsigned int wEA4;             /* 0xEA4: parts that take part in the test */
    unsigned int wEA8;             /* 0xEA8 */
    char padEAC[0x1A24 - 0xEAC];
    float f1A24;                   /* 0x1A24 */
    char pad1A28[0x1A2C - 0x1A28];
    short h1A2C;                   /* 0x1A2C */
    char pad1A2E[0x5FAC - 0x1A2E];
    int w5FAC;                     /* 0x5FAC */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern unsigned char D_580F00;

extern void mtx_push(void), mtx_pop(void);
extern float rsqrt_step2(float, float, float);
extern void F_46164(void);
extern void F_473E4(Vec *, Vec *);
extern void F_45714(Vec *, Vec *, unsigned int *);
extern void F_45A48(int);
extern void F_45B48(Player *, Player *);

float D_27493C = 1.5;
float D_274940 = 1.5;
float D_274944 = 1.3;

void F_455D4(void)
{
    cur->w88 = 0;
    cur->f78 = 0.0f;
    F_45714(g->pDCC, g2->pDCC, g->wC3C[0]);
    F_45A48(0);
    F_46164();
    F_473E4(&g->vE08, &g2->vE08);
    cur->f7C = cur->f74;
    cur->w8C = cur->w84;
    F_45714(g->pDBC, g2->pDBC, g->wC3C[1]);
    F_45A48(1);
    F_46164();
    F_473E4(&g->vE14, &g2->vE14);
    cur->f80 = cur->f74;
    cur->w90 = cur->w84;
}

void F_45678(void)
{
    Player *og, *oh;

    og = g;
    g = D_7511C;
    oh = g2;
    g2 = D_75120;
    g->wE70 = g->wE6C;
    g2->wE70 = g2->wE6C;
    cur->w88 = 0;
    cur->f78 = 0.0f;
    F_45714(g->pDBC, g2->pDBC, g->wC3C[1]);
    F_45A48(1);
    g = og;
    g2 = oh;
}

/* Tests the parts at a (player g) against those at b (player g2); out gets g2's parts touched by
   each part of g. The deepest overlap between two parts without a bit in wE7C goes to 0x74. */
void F_45714(Vec *a, Vec *b, unsigned int *out)
{
    float best;
    int n, i, j;
    unsigned int ma, mb, bit, bit2, hit;
    Vec *p, *q;
    float *r, *s;
    float x, y, z, ra, rb, dx, dy, dz, d, e;

    if (cur->w0 & 2)
        return;
    best = 0;
    mtx_push();
    p = a;
    r = g->fBBC;
    bit = 0x80000000;
    n = 0;
    ma = g->wE7C | 0x1088910;
    mb = g2->wE7C | 0x1088910;
    if (!(g->w5FAC & 1))
        g->wEA4 = 0xFFFFFFF0;
    if (!(g2->w5FAC & 1))
        g2->wEA4 = 0xFFFFFFF0;
    for (i = 0; i < 32; i++, p++, bit >>= 1) {
        if (g->wEA4 & bit) {
            x = p->x;
            y = p->y;
            z = p->z;
            ra = *r++;
            q = b;
            s = g2->fBBC;
            bit2 = 0x80000000;
            hit = 0;
            for (j = 0; j < 32; j++, q++, s++, bit2 >>= 1) {
                if (g2->wEA4 & bit2) {
                    dx = q->x - x;
                    dy = q->y - y;
                    dz = q->z - z;
                    rb = *s;
                    d = dx * dx + dy * dy + dz * dz;
                    e = ra + rb;
                    e = e * e;
                    if (e > d) {
                        e = ra + rb - rsqrt_step2(d, 0.5f, 1.5f) * d;
                        hit |= bit2;
                        if (e > best && !(ma & bit) && !(mb & bit2))
                            best = e;
                        n++;
                    }
                }
            }
            out[i] |= hit;
            if (i < 28)
                g->wE6C |= hit;
        }
    }
    cur->f74 = best;
    cur->w84 = n;
    cur->w88 += n;
    cur->f78 += best;
    if (n != 0)
        cur->w94 = 6;
    mtx_pop();
}

/* Turns g's table n round: g2's table gets, for each of its parts, the parts of g that touch it. */
void F_45A48(int n)
{
    unsigned int *src, *dst;
    unsigned int top, mi, mj, word, acc;
    int i, j;

    top = 0x80000000;
    acc = 0;
    if (cur->w0 & 2)
        return;
    dst = g2->wC3C[n];
    mi = top;
    for (i = 0; i < 32; i++) {
        src = g->wC3C[n];
        word = 0;
        mj = top;
        for (j = 0; j < 32; j++) {
            if (*src++ & mi)
                word |= mj;
            mj >>= 1;
        }
        *dst++ = word;
        if (i < 28)
            acc |= word;
        mi >>= 1;
    }
    g2->wE6C |= acc;
}

void F_45B14(void)
{
    F_45B48(g, g2);
    F_45B48(g2, g);
}

/* Collects in b's 0xEA8 all of b's parts that a's parts named in 0xE7C touch. */
void F_45B48(Player *a, Player *b)
{
    unsigned int mask = a->wE7C;
    unsigned int bit = 0x80000000;
    unsigned int acc = 0;
    unsigned int *p1 = a->wC3C[1];
    unsigned int *p2 = a->wC3C[2];
    unsigned int *p0 = a->wC3C[0];
    int i;

    if (mask == 0 || b->wE78 == 0) {
        b->wEA8 = acc;
        return;
    }
    for (i = 0; i < 32; i++, p1++, p2++, p0++, bit >>= 1) {
        if (mask & bit) {
            acc |= *p1;
            acc |= *p2;
            acc |= *p0;
        }
    }
    b->wEA8 = acc;
    if (D_580F00 & 0x80) {
        if (acc == 0) {
            for (;;) ;
        }
    }
}

/* Fills the 32 factors at 0xABC from the bits of the mask at 0xE7C. */
void F_45BDC(Player *p)
{
    unsigned int w, m, bit;
    float a, v;
    float *q;
    int i;

    w = p->w6C;
    a = 1.0f;
    v = p->f1A24;
    m = p->wE7C;
    q = p->fABC;
    bit = 0x80000000;
    if (w & 0x18000)
        a = D_274944;
    if (v == 0.0)
        v = D_274940;
    for (i = 0; i <= 31; i++, q++, bit >>= 1) {
        if ((w & 0x800000) && (bit & m) && p->h5E >= p->h1A2C)
            *q = v;
        else
            *q = a;
    }
    if (p->w5FAC == 0) {
        q = &p->fABC[28];
        v = 0.0f;
        for (i = 28; i <= 31; i++)
            *q++ = v;
    }
    if (p->w6C & 0x10000000)
        p->fABC[2] = D_27493C;
}
