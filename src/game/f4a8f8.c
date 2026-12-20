/* FUNC 0x4A8F8 0x5D4 */
/* RODATA 0xA1BE8 */
typedef struct {
    char pad0[0xC];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float f10, f14, f18, f1C, f20, f24; /* 0x10 */
    char pad28[0x4C - 0x28];
    union {
        int w;
        unsigned short h[2];
        unsigned char b[4];
    } u4C;                         /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x70 - 0x60];
    int w70;                       /* 0x70 */
    char pad74[0x84 - 0x74];
    int w84;                       /* 0x84 */
    char pad88[0x98 - 0x88];
    float f98;                     /* 0x98 */
    char pad9C[0xA4 - 0x9C];
    float fA4;                     /* 0xA4 */
    char padA8[0xAC - 0xA8];
    short sAC;                     /* 0xAC */
    char padAE[0x10C - 0xAE];
    float f10C;                    /* 0x10C */
    char pad110[0x1B0 - 0x110];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0x1B9 - 0x1B4];
    unsigned char b1B9;            /* 0x1B9 */
    char pad1BA[0xE90 - 0x1BA];
    int wE90;                      /* 0xE90 */
    char padE94[0xEFC - 0xE94];
    int wEFC;                      /* 0xEFC */
    float fF00, fF04, fF08, fF0C, fF10, fF14; /* 0xF00 */
    char padF18[0xF24 - 0xF18];
    float fF24;                    /* 0xF24 */
    short sF28;                    /* 0xF28 */
    unsigned char bF2A;            /* 0xF2A */
    char padF2B[0x19E0 - 0xF2B];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A04 - 0x19E4];
    float f1A04, f1A08;            /* 0x1A04 */
    char pad1A0C[0x1A2E - 0x1A0C];
    short s1A2E, s1A30, s1A32;     /* 0x1A2E */
    char pad1A34[0x61E8 - 0x1A34];
    float f61E8, f61EC, f61F0;     /* 0x61E8 */
} Player;

typedef struct {
    char pad0[0xC0];
    int wC0;                       /* 0xC0 */
} Cam;

typedef struct {
    float x, y;
} Vec2;

typedef struct {
    float k;
    short n, no;
} Rec;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Cam *D_75124;
extern Vec2 D_58172C;
extern float D_5813E8;
extern unsigned char D_580F00;
extern const Rec D_A1970[16];
extern int F_42E38(unsigned short);
extern void F_4B35C(void), F_4AECC(void), F_4AFF4(void);
extern void F_4AF70(short, float);
extern unsigned char F_4B04C(short);
extern short F_4B270(float);
extern void rotate_2d_to_scratch(float, float, int);

void F_4A8F8(void)
{
    int f = g->wEFC;
    int m, n;
    short k;
    float x, z, ax, az, lim;

    switch (g->bF2A) {
    case 0:
        if (g->wE90 == 0 || (g->wE90 & D_75124->wC0))
            break;
        if (g->w19E0 & 0x82B000)
            break;
        if (g->sAC <= 1)
            break;
        if (g->w84 & 0x800000) {
            if (g->s5E >= g->s1A32 + 30.0) {
                if (g->w84 & 0x400000) {
                    g->w84 |= 0x2000000;
                    g->w84 &= ~0x400000;
                } else {
                    F_42E38(0x5B4);
                }
                g->bF2A = 4;
                g->w70 &= ~0x10;
                g->sF28 = g->s1A32;
                g->wEFC |= 0x100;
                g->w84 &= ~0x800000;
            }
            break;
        }
        if (g->f98 < 1.4)
            break;
        if (!(f & 1) && !(g->w84 & 0x1000000))
            break;
        if (f & 0x80000) {
            if (!(f & 1))
                break;
        }
        x = g->f1C;
        z = g->f24;
        lim = 0.04f;
        ax = __builtin_fabs(x);
        az = __builtin_fabs(z);
        if (ax > az) {
            if (ax > lim) {
                z *= lim / ax;
                if (x < 0)
                    x = -lim;
                else
                    x = lim;
                if (D_580F00 & 0x80) {
                    if (z > lim)
                        while (1) ;
                }
            }
        } else {
            if (az > lim) {
                x *= lim / az;
                if (z < 0)
                    z = -lim;
                else
                    z = lim;
                if (D_580F00 & 0x80) {
                    if (x > lim)
                        while (1) ;
                }
            }
        }
        g->f1C = x;
        g->f24 = z;
        n = g->w84;
        if (n & 0x1000000) {
            n &= ~0x1000000;
            g->w84 = n;
            F_42E38(g->u4C.h[1]);
            F_4B35C();
            f |= 0x8000;
            g->wEFC = f;
            g->fF00 = g->f1C;
            g->fF04 = g->f20;
            g->fF08 = g->f24;
            F_4AECC();
        } else {
            f |= 0x108000;
            m = g->w70;
            if (f & 0x200)
                F_42E38(0x4F3);
            else
                F_42E38(0x4CA);
            if (m & 0x1000)
                g->w70 |= 0x1000;
            g->sF28 = 6;
            g->fF00 = g->f1C;
            g->fF04 = g->f20;
            g->fF08 = g->f24;
            g->wEFC = f;
            g->bF2A = 1;
            g->wEFC = f;
            g->f1C = 0;
            g->f20 = 0;
            g->f24 = 0;
        }
        break;
    case 1:
        if (g->sF28 != 0) {
            n = g->w84;
            if (n & 0x1000000) {
                n &= ~0x1000000;
                g->w84 = n;
                F_42E38(0x5B3);
                f |= 0x8000;
                g->wEFC = f;
                g->fF00 = g->f1C;
                g->fF04 = g->f20;
                g->fF08 = g->f24;
                F_4AECC();
            }
        } else {
            short no;
            float s;

            g->bF2A = 5;
            g->w70 &= ~0x10;
            g->wEFC &= ~0x100000;
            s = D_A1970[f & 0xF].k;
            no = D_A1970[f & 0xF].n;
            if (!(f & 0x1000)) {
                F_4AF70(no, s);
            } else if (no < 0) {
                F_4AF70(no, s);
            } else if (F_4B04C(no) == 0) {
                g->f20 = 0.03f;
                g->f1C = 0;
                g->f24 = 0;
            } else {
                F_4AFF4();
            }
        }
        break;
    case 2:
        break;
    case 3:
        if (g->sF28 != 0) {
            float a, b, c, u;

            rotate_2d_to_scratch(g->f61E8, g->f61F0, g->hC);
            u = g->f58 > g->s1A2E ? g->s1A2E : g->f58;
            a = g->fF0C;
            b = g->fF10;
            c = g->fF14;
            a += D_58172C.x;
            c += D_58172C.y;
            b += g->fF24 * u;
            g->f10 = a;
            g->f14 = b;
            g->f18 = c;
        } else {
            F_42E38(0x5B4);
            g->bF2A = 4;
            g->sF28 = g->s1A32;
        }
        break;
    case 4:
        if (g->w84 & 0x2000000) {
            F_42E38(g->u4C.h[1]);
            g->f1B0 = D_5813E8;
            g->fA4 = 0;
            g->f20 = D_5813E8 * 3.0f * g->f1A08;
            k = F_4B270(g->f1A04);
            g->b1B9 = (k - 3) * 2;
            g->bF2A = 5;
            g->sF28 = 0;
            f &= ~0x100;
            g->wEFC = f;
            g->sAC = k;
            g->f10C = 0;
            g->w70 &= ~0x10;
            g->w84 &= ~0x2000000;
            F_4AFF4();
        } else if (g->sF28 == 0) {
            g->f20 = 0.06f;
            g->fA4 = 0;
            k = F_4B270(g->f1A04);
            g->b1B9 = k * 2;
            f &= ~0x100;
            g->wEFC = f;
            g->sAC = k;
            g->bF2A = 5;
            g->w70 &= ~0x10;
            F_4AFF4();
        }
        break;
    case 5:
        break;
    }
}
