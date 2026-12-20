/* FUNC 0x4A084 0x874 */
/* RODATA 0xA1B90 */
typedef struct {
    char pad0[0x36];
    unsigned short h36;            /* 0x36 */
    char pad38[0x4C - 0x38];
    unsigned short h4C;            /* 0x4C */
    char pad4E[0x5A - 0x4E];
    unsigned short h5A, h5C, h5E;  /* 0x5A */
} Chara;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 0x4];
    short sC;                      /* 0xC */
    char padE[2];
    float f10, f14, f18, f1C, f20, f24; /* 0x10 */
    char pad28[0x4C - 0x28];
    union {
        int w;
        unsigned short h[2];
    } u4C;                         /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    unsigned short h5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70, w74;             /* 0x6C */
    char pad78[0x84 - 0x78];
    int w84;                       /* 0x84 */
    char pad88[0x8C - 0x88];
    Chara *p8C;                    /* 0x8C */
    float f90, f94, f98, f9C;      /* 0x90 */
    char padA0[0xAC - 0xA0];
    short sAC;                     /* 0xAC */
    char padAE[0xB4 - 0xAE];
    unsigned short hB4;            /* 0xB4 */
    char padB6[0xBA - 0xB6];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xF4 - 0xBB];
    float fF4, fF8, fFC, f100;     /* 0xF4 */
    char pad104[0x108 - 0x104];
    float f108, f10C, f110;        /* 0x108 */
    char pad114[0x130 - 0x114];
    float f130, f134, f138;        /* 0x130 */
    char pad13C[0x16C - 0x13C];
    float f16C;                    /* 0x16C */
    char pad170[0x1A2 - 0x170];
    short s1A2;                    /* 0x1A2 */
    char pad1A4[0x1A8 - 0x1A4];
    short s1A8;                    /* 0x1A8 */
    char pad1AA[0x1B0 - 0x1AA];
    float f1B0, f1B4;              /* 0x1B0 */
    char pad1B8[0x1B9 - 0x1B8];
    unsigned char b1B9;            /* 0x1B9 */
    char pad1BA[0xE90 - 0x1BA];
    int wE90;                      /* 0xE90 */
    char padE94[0xEFC - 0xE94];
    int wEFC;                      /* 0xEFC */
    char padF00[0xF2A - 0xF00];
    unsigned char bF2A;            /* 0xF2A */
    char padF2B[0x1A04 - 0xF2B];
    float f1A04, f1A08;            /* 0x1A04 */
    char pad1A0C[0x1A18 - 0x1A0C];
    float f1A18, f1A1C;            /* 0x1A18 */
    char pad1A20[0x1A28 - 0x1A20];
    short s1A28;                   /* 0x1A28 */
    char pad1A2A[0x1A30 - 0x1A2A];
    short s1A30, s1A32;            /* 0x1A30 */
    char pad1A34[0x1A7A - 0x1A34];
    unsigned char b1A7A;           /* 0x1A7A */
    char pad1A7B[0x1A8C - 0x1A7B];
    float f1A8C;                   /* 0x1A8C */
    char pad1A90[0x1AA8 - 0x1A90];
    short s1AA8;                   /* 0x1AA8 */
    char pad1AAA[0x1AB4 - 0x1AAA];
    float f1AB4, f1AB8, f1ABC;     /* 0x1AB4 */
    char pad1AC0[0x1AE8 - 0x1AC0];
    int w1AE8;                     /* 0x1AE8 */
    char pad1AEC[0x1B12 - 0x1AEC];
    short s1B12;                   /* 0x1B12 */
    char pad1B14[0x5DF8 - 0x1B14];
    int w5DF8;                     /* 0x5DF8 */
} Player;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_5813E8, D_5813F8, D_581400, D_5817F4;
extern int F_42E38(unsigned short);
extern void F_43BD8(int, int), sound_play_game(int), play_char_sound_noted(int);
extern void F_491F0(void), F_4A8F8(void);
extern float dist2(float, float, float, float);
extern void sincos_angle_to(int, float *);
extern float cos_angle(int), sin_angle(int);

void F_4A084(void)
{
    Chara *p = g->p8C;
    int w = g->w74;
    int f, k, n = 8;

    switch (g->bBA) {
    case 0:
        F_42E38(p->h36);
        g->bBA = 1;
        break;
    case 1:
        if (g->s5E < n)
            break;
        if (!(w & 0x20000000)) {
            g->u4C.w = 0x3000000;
            break;
        }
        F_42E38(p->h5A);
        g->f58 = 10.0f;
        g->s5E = 10;
        g->bBA = 2;
    case 2:
        f = g->w0;
        k = g->w6C;
        if (g->wE90 != 0 && (short)__builtin_abs(g->sC) <= 0x3000) {
            g->u4C.w = 0x3000000;
            F_42E38(p->h4C);
        } else if (!(w & 0x20000000)) {
            g->u4C.w = 0x3000000;
        } else if (f < 0) {
            if (f & 0x2000000)
                F_42E38(p->h5C);
            else if (k & 0x8000000)
                F_42E38(p->h5E);
            else
                F_42E38(p->h5E);
        }
        break;
    }
}

void F_4A1A4(void)
{
    if (g->s5E < g->s1A28)
        return;
    g->u4C.w = 0;
}

void F_4A1C0(void)
{
    switch (g->bBA) {
    case 0:
        g->s1A8 = g2->s1B12;
        g->bBA = 1;
    case 1:
        if ((g2->w1AE8 & 0x800000) && g2->s1B12 == g->s1A8) {
            g->s5E = g->s1AA8;
            g->f58 = g->f1A8C;
        } else {
            g->u4C.w = 0x1000000;
            F_491F0();
        }
        break;
    }
}

/* Movement state: case 0 works out the speed for the move (towards the
   nearest wall, along a target point, or straight ahead), case 1 keeps
   closing in on the target.  `h` is one variable with two uses (z distance
   and tolerance), and sound_play_game is called in both arms of an `if`: both can
   only be seen in the original's scheduling and register numbers. */
void F_4A240(void)
{
    unsigned char st = g->bBA;
    int f = g->w84;
    int w = g->u4C.w;
    float h;

    switch (st) {
    case 0: {
        unsigned short no;

        if (g->s5E < g->s1A32)
            return;
        g->bF2A = 0;
        no = g->u4C.h[1];
        g->w6C &= ~0x40000000;
        g->f108 = g->f10C = g->f110 = 0;
        g->fF8 = g->fFC = g->f100 = 0;
        g->f1B0 = !(f & 0x28000000) ? g->f1B4 : D_5813E8;
        if (no != 0 && no != g->h5C)
            F_42E38(no);
        if (f & 0x800000) {
            float pt[4][2];
            float d[4];
            float x, z, lim, min;
            float v = (float)(D_581400 + 0.8) * 2 / 40.0f;
            unsigned char i, k;

            g->w5DF8 = 4;
            g->f1B0 = g->f1B4;
            g->f20 = D_5813E8 * 0.25 * 40.0 + v;
            x = g->f10;
            z = g->f18;
            lim = D_5813F8;
            pt[0][1] = pt[3][0] = -lim;
            pt[2][1] = pt[1][0] = lim;
            pt[0][0] = pt[2][0] = g2->f1AB4;
            pt[1][1] = pt[3][1] = g2->f1ABC;
            d[0] = dist2(x, z, pt[0][0], pt[0][1]);
            d[1] = dist2(x, z, pt[1][0], pt[1][1]);
            d[2] = dist2(x, z, pt[2][0], pt[2][1]);
            k = 0;
            d[3] = dist2(x, z, pt[3][0], pt[3][1]);
            min = d[0];
            for (i = 1; i < 4; i++) {
                if (min > d[i]) {
                    k = i;
                    min = d[i];
                }
            }
            g->f1C = (pt[k][0] - x) / 30.0;
            g->f24 = (pt[k][1] - z) / 30.0;
            g->b1A7A = k;
        } else {
            float t = g->b1B9;
            float v = g->f1B0 * g->f1A08;

            v -= g->f10C;
            v *= t * 0.5 + 0.5;
            v += (g->f1A04 - g->f98) / t;
            g->sAC = g->b1B9;
            g->f20 = v;
            if (f & 0x8000000) {
                float m[2];
                float x = g->f130, z = g->f138;
                float a = g->f1A18, b = g->f1A1C;
                float cx, cz, dx, r, d;

                sincos_angle_to(g->hB4, m);
                z -= a * m[1] - b * m[0];
                x -= -a * m[0] + b * m[1];
                cx = g->f94;
                cz = g->f9C;
                dx = x - cx;
                h = z - cz;
                r = g->f16C;
                d = dx * dx + h * h;
                if (d > r * r) {
                    asm ("frsqrte %0,%1" : "=f" (d) : "f" (d));
                    r *= d;
                    x = dx * r + cx;
                    z = h * r + cz;
                }
                g->f130 = x;
                g->f138 = z;
            } else {
                float s = g->fF4;
                float lim = t * 0.05;
                unsigned short ang;

                if (!(f & 0x40000000)) {
                    float n;

                    if (f & 0x20000000) {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    } else {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    }
                    lim = t * n;
                }
                if (s != 0 && !(f & 0x4000000)) {
                    float r, v;

                    v = 0;
                    h = 0.4f;
                    r = g->f90;
                    if (g->w74 < 0) {
                        v = r;
                        if (v >= 0)
                            v = -v;
                    }
                    if (lim < v + h)
                        lim = lim < v - h ? lim : v - h;
                    if (r <= 0.8) {
                        if (v < 0) {
                            v += h;
                            lim = lim >= v ? lim : v;
                        } else {
                            v -= h;
                            lim = lim <= v ? lim : v;
                        }
                    }
                }
                s *= lim / t;
                ang = g->sC;
                g->f1C = s * sin_angle(ang);
                g->f24 = -s * cos_angle(ang);
            }
        }
        F_43BD8(g->w0, g->w6C);
        g->bBA = st + 1;
        if (f & 0x8000000)
            sound_play_game(0xA02E06);
        else
            sound_play_game(0xA02E06);
        break;
    }
    case 1:
        if ((f & 0x10000000) && g->sAC <= g->s1A2) {
            f &= ~0x10000000;
            g->w84 = f;
            if (g->h5C != g->u4C.h[1])
                F_42E38(w);
        }
        if (f & 0x8000000) {
            unsigned short n = g->sAC;

            if (n != 0) {
                float k = n;
                float x, z, dx, dz;

                x = g->f10;
                k = 1.0f / k;
                k *= D_5817F4;
                dx = g->f130;
                dx -= g->f94;
                dz = g->f138;
                dz -= g->f9C;
                dx *= k;
                dz *= k;
                x += dx;
                z = g->f18;
                z += dz;
                g->f10 = x;
                g->f18 = z;
            }
        }
        if (g->w0 & 0x20000000) {
            F_4A8F8();
        } else {
            if (f & 0x20000000)
                play_char_sound_noted(2);
            else
                play_char_sound_noted(1);
            g->wEFC = 0;
            g->bF2A = 0;
            g->u4C.w = 0;
            g->f1C = 0;
            g->f20 = 0;
            g->f24 = 0;
            g->f108 = 0;
            g->f10C = 0;
            g->f110 = 0;
            if (g->s5E < g->s1A30)
                g->w6C |= 0x80000000;
        }
        break;
    }
}
