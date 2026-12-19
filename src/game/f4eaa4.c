/* FUNC 0x4EAA4 0x438 */
/* RODATA 0xA1E38 */
typedef struct {
    char pad0[0x5E];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70, w74, w78, w7C;   /* 0x6C */
    char pad80[0x90 - 0x80];
    float f90;                     /* 0x90 */
    char pad94[0xB2 - 0x94];
    short sB2;                     /* 0xB2 */
    char padB4[0x15C - 0xB4];
    float f15C, f160, f164;        /* 0x15C */
    char pad168[0x19EC - 0x168];
    int w19EC;                     /* 0x19EC */
    char pad19F0[0x1A2C - 0x19F0];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1B10 - 0x1A2E];
    short s1B10;                   /* 0x1B10 */
    char pad1B12[0x5E0A - 0x1B12];
    short s5E0A;                   /* 0x5E0A */
    char pad5E0C[0x6057 - 0x5E0C];
    unsigned char b6057;           /* 0x6057 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern int F_4F298(int, int, short, short, short);
extern int F_4F334(int, int, short, short, short);
extern int F_4EEDC(int, int, int);

void F_4EAA4(int a, int b, int c, short d)
{
    short x, y;
    int r, n, m, t, w, w2;
    float z, lim, ofs;

    if (b & 0x8010040) {
        g->w7C = 0;
        g->w78 = 0;
        return;
    }
    x = g->sB2;
    y = g2->s1B10;
    r = F_4F298(a, 0, x, y, d);
    r = F_4F334(a, r, x, y, d);
    z = g->f90;
    lim = 1.8f;
    n = 0;
    m = 0;
    if (c & 0x800000) {
        if (r & 0x80000000) {
            if (z <= g->f160)
                m = 0x40000000;
            if (z <= lim)
                n = 0x40000000;
        } else if (r & 0x2000000) {
            if (z <= g->f164)
                m = 0x1000000;
            if (z <= lim)
                n = 0x1000000;
        } else if (r & 0x8000000) {
            if (z <= g->f160)
                m = 0x4000000;
            if (z <= lim)
                n = 0x4000000;
        } else if (r & 0x20000000) {
            if (z <= g->f160)
                m = 0x10000000;
            if (z <= lim)
                n = 0x10000000;
        }
    } else if (b & 0x8000) {
        if (r & 0x82000000) {
            if (a & 0x2000000) {
                if (z <= 1.8) {
                    if (a & 0x4000000) {
                        m = 0x40000;
                        n = 0x40000;
                    } else {
                        m = 0x80000;
                        n = 0x80000;
                    }
                }
            } else {
                if (z <= 1.55) {
                    if (a & 0x4000000) {
                        m = 0x100000;
                        n = 0x100000;
                    } else {
                        m = 0x200000;
                        n = 0x200000;
                    }
                }
            }
        }
    } else if ((t = r & 0xA8400000) != 0) {
        ofs = 0;
        if (g2->w70 & 0x2000)
            ofs += 0.1;
        if (z <= g->f15C + ofs)
            m = t;
        if (z <= ofs + 1.5) {
            if (r & 0x80000000)
                m |= 0x800000;
        }
        if (z <= ofs + 1.8)
            n = t;
    } else if (r & 0x2000000) {
        if (z <= g->f164)
            m = 0x2000000;
        if (z <= 1.8)
            n = 0x2000000;
    }
    if (g->w6C & 0x8000000) {
        n = 0;
        m = 0;
    } else if (!(g2->w70 & 0x10000)) {
        if (!(b & 0x800000)) {
            if (!(b & 0x20640000) || (b & 0x1000)) {
                m = 0;
                if (!(b & 0x4000))
                    n = 0;
            }
        } else if (!(g2->w19EC & 0x4000000)) {
            if (g2->s5E < g2->s1A2C / 2) {
                m = 0;
            } else {
                n = 0;
                m = 0;
            }
        }
    }
    m = F_4EEDC(r, m, n);
    w = g->w6C;
    w2 = g2->w6C;
    if (!(w & 0x80BC000) && !(w2 & 0x8090000) && g->s5E0A != 0) {
        if (r & 0xC0000000)
            m |= 0x800;
        else if (r & 0x3000000)
            m |= 0x400;
    }
    if (g->w70 & 0x80000) {
        if (r & 0x80000000)
            m |= 0x200;
        else if (r & 0x2000000)
            m |= 0x100;
    }
    if (g->b6057 != 0 || (g2->w70 & 0x400)) {
        n = 0;
        m = 0;
    }
    g->w78 = m;
    g->w7C = n;
}
