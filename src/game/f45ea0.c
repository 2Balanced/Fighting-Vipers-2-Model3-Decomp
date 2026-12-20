/* FUNC 0x45EA0 0x17C */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    unsigned char b8;              /* 0x8 */
    char pad9[0xC - 9];
    short sC;                      /* 0xC */
    char padE[0x5C - 0xE];
    unsigned short h5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xE6C - 0x70];
    int wE6C;                      /* 0xE6C */
    int wE70;                      /* 0xE70 */
    char padE74[4];
    int wE78;                      /* 0xE78 */
    int wE7C;                      /* 0xE7C */
    int wE80;                      /* 0xE80 */
    char padE84[0xEC6 - 0xE84];
    unsigned short hEC6;           /* 0xEC6 */
    char padEC8[0x1A2C - 0xEC8];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1A6A - 0x1A2E];
    short s1A6A;                   /* 0x1A6A */
    char pad1A6C[4];
    unsigned char b1A70;           /* 0x1A70 */
    char pad1A71[4];
    unsigned char b1A75;           /* 0x1A75 */
    signed char b1A76;             /* 0x1A76 */
} Player;

typedef struct {
    char pad0[0xD0];
    short sD0;                     /* 0xD0 */
} Obj;

register Obj *cur asm("r12");

extern void calc_hit_frame_counts(Player *, Player *, unsigned char, unsigned char);
extern void calc_profit_hit(Player *, Player *, unsigned char, unsigned char);

int F_45EA0(Player *p, Player *q)
{
    int f = p->w0;
    int ret = 0;
    unsigned short old = p->hEC6;
    unsigned short now = p->h5C;
    short d;
    signed char k;
    int m;

    p->hEC6 = now;
    if (!(p->w6C & 0x800000)) {
        f &= ~0x1000;
        p->w0 = f;
        return ret;
    }
    if (old != now) {
        f &= ~0x1000;
        p->w0 = f;
    }
    if (f & 0x1000)
        return 0;
    d = cur->sD0;
    d -= p->sC;
    k = p->b1A76;
    if (!p->b8)
        d -= 0x8000;
    if (d < 0)
        d = -d;
    if ((k == 5 || k == 9) && d > 0x6000 && p->s1A6A == 0)
        return 0;
    if (p->s5E >= p->s1A2C) {
        calc_hit_frame_counts(p, q, p->b1A75, p->b1A70);
        calc_profit_hit(p, q, 0, p->b1A70);
        if (p->s5E == p->s1A2C)
            m = q->wE6C;
        else
            m = q->wE6C | q->wE70;
        m &= ~q->wE80;
        m &= p->wE7C;
        q->wE78 = m;
        if (m == 0)
            return 0;
        f |= 0x1000;
        p->w0 = f;
        ret = 1;
    }
    return ret;
}
