/* FUNC 0x4B650 0x5A8 */
/* RODATA 0xA1CA0 */
typedef struct {
    char pad0[0x70];
    unsigned char b70;             /* 0x70 */
    char pad71[0xA6 - 0x71];
    unsigned short hA6, hA8, hAA, hAC, hAE, hB0, hB2, hB4, hB6, hB8, hBA, hBC, hBE, hC0; /* 0xA6 */
} Chara;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x14 - 4];
    float f14, f18, f1C, f20, f24; /* 0x14 */
    char pad28[0x4C - 0x28];
    union {
        int w;
        unsigned char b[4];
    } u4C;                         /* 0x4C */
    int w50;                       /* 0x50 */
    char pad54[0x5E - 0x54];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70, w74;             /* 0x6C */
    char pad78[0x84 - 0x78];
    int w84;                       /* 0x84 */
    Chara *p88, *p8C;              /* 0x88 */
    char pad90[0xA8 - 0x90];
    float fA8;                     /* 0xA8 */
    short sAC, sAE;                /* 0xAC */
    char padB0[0xBA - 0xB0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xF8 - 0xBB];
    float fF8, fFC, f100;          /* 0xF8 */
    char pad104[0x1AC - 0x104];
    short s1AC;                    /* 0x1AC */
    char pad1AE[0x1B9 - 0x1AE];
    unsigned char b1B9;            /* 0x1B9 */
    char pad1BA[0xEFC - 0x1BA];
    int wEFC;                      /* 0xEFC */
    char padF00[0xF2A - 0xF00];
    unsigned char bF2A;            /* 0xF2A */
    char padF2B[0x1A30 - 0xF2B];
    short s1A30, s1A32;            /* 0x1A30 */
    char pad1A34[0x1A52 - 0x1A34];
    short s1A52;                   /* 0x1A52 */
    char pad1A54[0x1B04 - 0x1A54];
    unsigned char b1B04;           /* 0x1B04 */
    char pad1B05[3];
    short s1B08;                   /* 0x1B08 */
    char pad1B0A[0x1B16 - 0x1B0A];
    unsigned char b1B16;           /* 0x1B16 */
    char pad1B17[0x6052 - 0x1B17];
    unsigned char b6052, b6053, b6054; /* 0x6052 */
    char pad6055[0x605C - 0x6055];
    int w605C;                     /* 0x605C */
} Player;

typedef struct {
    char pad0[0xC];
    unsigned short sC;             /* 0xC */
} Obj;

typedef struct {
    float x, y;
} Vec2;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Obj *D_7515C;
extern Vec2 D_58172C;
extern void rotate_2d_to_scratch(float, float, int);
extern void play_char_sound_noted(int);
extern int F_42E60(unsigned short);
extern void F_43BD8(int, int), F_43C1C(int, int);
extern void F_4BBF8(void);

void F_4B650(void)
{
    int f = g->u4C.w;
    Chara *p, *q;
    int m;
    unsigned short no, k0, n1, n2, t;
    float x, y, z, up, down, add, dx, dz;

    switch (g->bBA) {
    case 0:
        if (g->b1B04 == 0xA && g->s1B08 < g->s1A32) {
            float a = g->fF8, b = g->fFC, c = g->f100;

            g->f1C = a;
            g->f20 = b;
            g->f24 = c;
        }
        p = g->p8C;
        g->w0 |= 0x8000000;
        if (g->sAC < g->s1A52 || (!(g->w0 & 0x10000000) && g->f14 < 1.4)) {
            g->bBA = 3;
            g->u4C.w |= 0x400000;
            break;
        }
        if (g->w605C == 1)
            k0 = p->hAA + 0x4000;
        else
            k0 = p->hA6 + 0x4000;
        F_4BBF8();
        if (g->w0 & 0x4000000)
            break;
        g->sAE = 0;
        F_42E60(k0);
        g->bBA = 1;
    case 1:
        if (g->s5E < g->s1A32)
            break;
        if (g->sAC > g->s1A52) {
            if (g2->b1B16 != 5) {
                if (f & 0x20000) {
                    float a = g->f1C * 2, b = g->f24 * 2;

                    g->f1C = a;
                    g->f24 = b;
                } else if (f & 0x10000) {
                    g->f1C = 0;
                    g->f24 = 0;
                }
            }
            if (f & 0x100000) {
                dz = 0.05f;
                dx = 0;
            } else if (f & 0x200000) {
                dz = -0.05f;
                dx = 0;
            } else {
                dz = 0;
                dx = 0;
            }
            rotate_2d_to_scratch(dx, dz, D_7515C->sC);
            dx = D_58172C.x;
            dz = D_58172C.y;
            y = g->f20;
            x = g->f1C - dx;
            z = g->f24 + dz;
            g->f1C = x;
            g->f24 = z;
            if (f & 0x40000) {
                up = 0.375f;
                down = 2.5f;
                if (g->w605C == 1)
                    add = -0.02f;
                else
                    add = 0;
            } else {
                if (f & 0x80000) {
                    up = 2.5f;
                    down = 0.75f;
                    if (g->w605C == 1)
                        add = 0.03f;
                    else
                        add = 0.05f;
                } else {
                    down = 1.25f;
                    up = 1.25f;
                    add = 0.02f;
                }
                if (g->f14 < 1.7)
                    add += 0.02;
            }
            if (y >= 0)
                y *= up;
            else
                y *= down;
            y += add;
            if (y > 0.1)
                y = 0.1f;
            g->f20 = y;
        }
        F_43BD8(g->w0, g->w6C);
        g->bBA = 2;
        break;
    case 2:
        if (g->w0 & 0x20000000) {
            if (g->s5E < g->s1AC)
                break;
            g->bBA = 1;
            g->u4C.b[0] = 7;
            g->u4C.b[1] = 0;
            g->w84 = 0;
            g->bF2A = 0;
            g->wEFC = 0xC0000;
            g->w0 &= ~0x8000000;
            g->w6C &= 0x7FFFFFFF;
            g->w6C |= 0x80000;
            g->b1B9 = g->p88->b70;
        } else {
            g->b6052 = 1;
            F_43C1C(g->w0, g->w6C);
            play_char_sound_noted(1);
            g->bBA = 4;
        }
        break;
    case 3:
        no = 0;
        if (g->sAC > 0)
            break;
        m = g->u4C.w;
        q = g->p8C;
        g->b6054 = 0;
        g->sAE = 0;
        if (m & 0x10000) {
            if (g->w74 & 0x80000000)
                no = q->hBA;
            else
                no = q->hB0;
        } else if (m & 0x20000) {
            if (g->w74 & 0x80000000)
                no = q->hBC;
            else
                no = q->hB2;
        } else if (m & 0xC0000) {
            if (g->w74 & 0x80000000) {
                n1 = q->hC0;
                n2 = q->hBE;
            } else {
                n1 = q->hB4;
                n2 = q->hB6;
            }
            if (g->w0 & 0x40000000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (g->w0 & 0x200000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (m & 0x80000)
                no = n1;
            else if (m & 0x40000)
                no = n2;
        } else {
            if (g->w74 & 0x80000000)
                no = q->hB8;
            else
                no = q->hAE;
        }
        F_4BBF8();
        if (g->w0 & 0x4000000) {
            g->w50 = 0xB000000;
            g->w6C |= 0x20000;
            g->f14 = 0;
        } else {
            F_42E60(no);
            g->bBA = 4;
            g->f14 = g->fA8;
        }
        break;
    case 4:
        if (g->s5E < g->s1A30)
            break;
        g->w50 = 0x1000000;
        g->w0 &= ~0x8000000;
        g->w6C &= 0x7FFFFFFF;
        g->w70 &= ~0x1000;
        break;
    }
}
