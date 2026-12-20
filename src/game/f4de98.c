/* FUNC 0x4DE98 0x5F8 */
/* RODATA 0xA1E00 */
typedef struct {
    float x, y, z;
} Vec;

typedef float Mat[12];

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    short sC;                      /* 0xC */
    char padE[0x4C - 0xE];
    unsigned char b4C;             /* 0x4C */
    char pad4D[0x5E - 0x4D];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70;                  /* 0x6C */
    char pad74[0x94 - 0x74];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xAC - 0xA0];
    short sAC, sAE, sB0, sB2;      /* 0xAC */
    char padB4[0xBB - 0xB4];
    unsigned char bBB;             /* 0xBB */
    int wBC, wC0, wC4, wC8;        /* 0xBC */
    char padCC[0xD0 - 0xCC];
    int wD0, wD4, wD8, wDC;        /* 0xD0 */
    char padE0[0xEC - 0xE0];
    int wEC;                       /* 0xEC */
    char padF0[0x13C - 0xF0];
    float f13C, f140, f144, f148, f14C, f150; /* 0x13C */
    char pad154[0x1AE - 0x154];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0x19E8 - 0x1B0];
    int w19E8;                     /* 0x19E8 */
    char pad19EC[0x1A04 - 0x19EC];
    float f1A04;                   /* 0x1A04 */
    char pad1A08[0x1A4E - 0x1A08];
    short s1A4E, s1A50;            /* 0x1A4E */
    char pad1A52[0x1A75 - 0x1A52];
    unsigned char b1A75;           /* 0x1A75 */
    char pad1A76[0x1A7E - 0x1A76];
    unsigned char b1A7E, b1A7F;    /* 0x1A7E */
    char pad1A80[0x5FD0 - 0x1A80];
    short s5FD0, s5FD2, s5FD4, s5FD6; /* 0x5FD0 */
    char pad5FD8[0x6048 - 0x5FD8];
    short s6048;                   /* 0x6048 */
    char pad604A[0x6051 - 0x604A];
    unsigned char b6051;           /* 0x6051 */
    char pad6052[0x6057 - 0x6052];
    unsigned char b6057;           /* 0x6057 */
    char pad6058[0x6338 - 0x6058];
    Mat m6338[28];                 /* 0x6338 */
} Player;

typedef struct {
    char pad0[0xC];
    short sC;                      /* 0xC */
} Obj;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Obj *D_7515C;
extern int D_58FD4C, D_58FD50;
extern const Vec D_A1DC8[2], D_A1DE0[2];
extern void F_48150(void), mtx_push(void), mtx_pos_clear(void), mtx_pop(void), player_landing_check(void);
extern void mtx_load(float *);
extern int F_4E490(const Vec *, Vec *);
extern int atan2_angle(float, float);
extern short F_4B270(float);
extern short F_4E5F8(signed char);
extern short F_4E5D4(short);

void F_4DE98(void)
{
    int s, f;
    short a, b, d, t, v;
    signed char n;

    F_48150();
    s = g->w0;
    f = g->w6C;
    if (g->bBB == 4) {
        g->bBB = 0;
        if (f & 0x10000) {
            g->b6057 = 6;
            g2->b6057 = 6;
            f &= ~0x10000;
        }
    }
    if ((((f & 0x400) << 15) ^ s) & 0x2000000)
        s |= 0x200000;
    else
        s &= ~0x200000;
    g->wC8 = g->wC4;
    g->wC4 = g->wBC | g->wC0;
    if (!(D_58FD4C & 0x1000000) || !(D_58FD50 & 0x18000)) {
        g->wDC = g->wD8;
        g->wD8 = g->wD0 | g->wD4;
    }
    if (!(f & 0x2028000)) {
        g->s1AE = g->sC;
    } else {
        float x1, y1, z1, x2, y2, z2, gx, gy, gz;

        mtx_push();
        mtx_load(g->m6338[1]);
        mtx_pos_clear();
        a = F_4E490(D_A1DC8, (Vec *)&g->f13C);
        mtx_load(g->m6338[22]);
        mtx_pos_clear();
        b = F_4E490(D_A1DE0, 0);
        mtx_load(g->m6338[17]);
        mtx_pos_clear();
        t = F_4E490(D_A1DE0, 0);
        g->s5FD0 = a;
        g->s5FD2 = b;
        a = t;
        g->s5FD4 = a;
        mtx_pop();
        y1 = g->m6338[22][10];
        gx = g->f94;
        gy = g->f98;
        gz = g->f9C;
        x1 = g->m6338[22][9];
        z1 = g->m6338[22][11];
        x2 = g->m6338[17][9];
        y2 = g->m6338[17][10];
        z2 = g->m6338[17][11];
        n = 0;
        if ((float)__builtin_fabs(y1 - gy) <= 0.4)
            n = 1;
        if ((float)__builtin_fabs(y2 - gy) <= 0.4)
            n += 2;
        if (n != 0) {
            if (n == 3) {
                x2 += x1;
                z2 += z1;
                x2 *= 0.5;
                z2 *= 0.5;
                n = 1;
            } else if (!(f & 0x28000)) {
                n = 0;
            } else {
                if (n != 2) {
                    x2 = x1;
                    z2 = z1;
                }
                n = 1;
            }
        }
        if (n != 0) {
            float dx = x2 - gx;

            t = atan2_angle(gz - z2, dx);
            g->s5FD6 = t;
            a = 0;
            if (g->f140 < 0.0)
                a = -0x8000;
            z2 -= gz;
            if (g->f148 * dx + g->f150 * z2 >= 0.0)
                a ^= 0x8000;
            if (f & 0x28000) {
                if (a < 0)
                    f |= 0x100;
                else
                    f &= ~0x100;
            }
            a += t;
        } else {
            a = b + ((unsigned short)(a - b) >> 1);
        }
        g->s1AE = a;
    }
    g->w6C = f;
    g->w0 = s;
    g->sAC = F_4B270(g->f1A04);
    player_landing_check();
    s = g->w0;
    f = g->w6C;
    d = D_7515C->sC;
    if ((f & 0x20001000) == 0x1000)
        d += g->s1AE;
    else
        d += g->sB2;
    if (d < 0)
        s |= 0x40000000;
    else
        s &= ~0x40000000;
    if (s & 1) {
        int w = g->w19E8;
        int m = 0;

        if (f & 0x800000) {
            switch (g->b1A75) {
            case 0: case 7: case 8:
                m |= 0x20000000;
            case 1: case 3:
                if (!(w & 0x800000))
                    m |= 0x80000000;
                break;
            case 4:
                if (!(w & 0x800000)) {
                    m |= 0x80000000;
                    m |= 0x40000000;
                }
                break;
            case 2: case 5: case 6: case 9:
                m |= 0x10000000;
                if (!(w & 0x800000))
                    m |= 0x40000000;
                break;
            }
            if (m == 0)
                m |= 0x10000;
        }
        g->wEC = m;
    }
    s &= ~0x400000;
    if (!(s & 0x4000000)) {
        if (g->s1A4E != 0) {
            if (g->s1A4E < g->s5E) {
                if (g->s1A50 < g->sAC)
                    s |= 0x400000;
            }
        }
    }
    v = g->sAE;
    g->b6051 = 0;
    if (v == 0) {
        if (g->b4C == 0x1A) {
            short p = g->s5E;
            short lo = g->b1A7F;
            short hi = g->b1A7E;

            if (lo == 0 || lo <= p) {
                g->b6051 = 7;
                v = p - hi;
            } else {
                g->b6051 = 6;
                v = lo * 2 - p - hi;
            }
        } else if (f & 0x1000) {
            v = F_4E5F8(0);
        } else if (g->w70 & 0x2000) {
            g->b6051 = 0xD;
        } else if (s & 0x8000000) {
            v = F_4E5F8(1);
        } else if (f & 0x10000) {
            v = F_4E5F8(1);
        } else if (f & 0x8000) {
        } else if (f & 0x800A0000) {
            v = F_4E5F8(1);
        } else {
            g->b6051 = 0xA;
        }
    } else {
        g->b6051 = 1;
        if (v < 0)
            v = 0;
        if (f & 0x8000) {
            if (f & 0x400000)
                g->b6051 = 2;
            else
                v = F_4E5D4(v);
        } else if (f & 0x20000) {
            v = F_4E5D4(v);
        }
    }
    if (v < 0)
        v = 0;
    g->s6048 = v;
    g->w6C = f;
    g->w0 = s;
}
