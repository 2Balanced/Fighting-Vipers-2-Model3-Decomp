/* FUNC 0x477E0 0x384 */
/* RODATA 0xA1718 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC0 - 4];
    int wC0;                       /* 0xC0 */
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[8];
    short sC;                      /* 0xC */
    char padE[2];
    float f10, f14, f18, f1C, f20, f24;    /* 0x10 */
    char pad28[0x58 - 0x28];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x94 - 0x70];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0x1AE - 0xA0];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0x1BA - 0x1B0];
    unsigned char b1BA;            /* 0x1BA */
    char pad1BB[0xDBC - 0x1BB];
    Vec *pDBC;                     /* 0xDBC */
    char padDC0[0xDE4 - 0xDC0];
    float fDE4, fDE8, fDEC;        /* 0xDE4 */
    char padDF0[0xE90 - 0xDF0];
    int wE90;                      /* 0xE90 */
    char padE94[0xEFB - 0xE94];
    unsigned char bEFB;            /* 0xEFB */
    char padEFC[0x19F0 - 0xEFC];
    int w19F0;                     /* 0x19F0 */
    char pad19F4[0x1A28 - 0x19F4];
    short s1A28;                   /* 0x1A28 */
} Player;

register Obj *cur asm("r12");

extern float D_274950, D_274954, D_5813F8;
extern unsigned char D_58FDA3;
extern void F_47BA8(Player *, float, float, float);
extern void F_47D70(Player *, float *, float *);

void F_477E0(Player *p)
{
    float ax, az, y, top, hi, lo, lim, out, step;
    short t;
    int i;
    Vec *q;

    ax = __builtin_fabs(p->f94);
    az = __builtin_fabs(p->f9C);
    y = p->f98;
    if (p->bEFB != 0) {
        if (p->w6C & 0x1000) {
            p->bEFB = 0;
            F_47BA8(p, p->fDE4, p->fDE8, p->fDEC);
        }
        if (!(p->bEFB & 2) && D_58FDA3 == 0) {
            top = D_274950;
            hi = top + 0.2;
            lim = D_5813F8 + D_274954;
            out = lim + 0.2;
            lo = top - 0.2;
            if (y < hi && y > top) {
                if (ax < out && az < out) {
                    if (ax > D_5813F8 || az > D_5813F8) {
                        p->bEFB |= 2;
                        p->b1BA = 0x1F;
                        p->w19F0 = 0x7A6;
                        p->w0 &= ~0x20000000;
                        p->f14 = top;
                        p->f1C = 0;
                        p->f20 = 0;
                        p->f24 = 0;
                        if (p->wE90 & 1) {
                            p->f18 = -lim;
                            p->f9C = -lim;
                            p->s1AE = -0x8000;
                            p->sC = -0x8000;
                        } else if (p->wE90 & 2) {
                            p->f10 = lim;
                            p->f94 = lim;
                            p->s1AE = -0x4000;
                            p->sC = -0x4000;
                        } else if (p->wE90 & 4) {
                            p->f18 = lim;
                            p->f9C = lim;
                            p->s1AE = 0;
                            p->sC = 0;
                        } else if (p->wE90 & 8) {
                            p->f10 = -lim;
                            p->f94 = -lim;
                            p->s1AE = 0x4000;
                            p->sC = 0x4000;
                        }
                    }
                }
            }
            if (y < lo) {
                step = 0.05f;
                q = p->pDBC;
                for (i = 0; i < 28; i++, q++) {
                    if ((p->wE90 & 5) && __builtin_fabs(q->z) - 0.1 < D_5813F8) {
                        if (p->wE90 & 1)
                            p->f18 -= step;
                        if (p->wE90 & 4)
                            p->f18 += step;
                        break;
                    }
                    if ((p->wE90 & 0xA) && __builtin_fabs(q->x) - 0.1 < D_5813F8) {
                        if (p->wE90 & 2)
                            p->f10 += step;
                        if (p->wE90 & 8)
                            p->f10 -= step;
                        break;
                    }
                }
            }
        } else {
            t = p->s1A28 - 1;
            if (p->s5E >= t) {
                p->s5E = t;
                p->f58 = t;
            }
        }
    } else {
        if ((p->w0 & 0x4000000) && cur->wC0 != 0)
            return;
        if (!(cur->w0 & 0x40) && !(p->w6C & 0x3000))
            F_47D70(p, &p->fDE4, &p->fDEC);
        F_47BA8(p, p->fDE4, p->fDE8, p->fDEC);
    }
}
