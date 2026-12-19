/* FUNC 0x6B6D4 0x2B4 */
/* RODATA 0xB25E0 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    short s0, s2, s4, s6, s8, sA, sC, sE;  /* 0x0 */
    unsigned char b10;             /* 0x10 */
    signed char b11;
    unsigned char b12, b13;
    unsigned short h14, h16, h18;  /* 0x14 */
    unsigned short h1A, h1C, h1E;  /* 0x1A */
    float f20, f24, f28;           /* 0x20 */
} Part;                            /* 0x2C */

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x5FAC - 0xB9];
    unsigned int w5FAC;            /* 0x5FAC */
    float *w5FB0, *w5FB4;          /* 0x5FB0 */
    char pad5FB8[0x604E - 0x5FB8];
    unsigned char b604E;           /* 0x604E */
    char pad604F[0x6338 - 0x604F];
    float m6338[56][12];           /* 0x6338 */
    float m6DB8[12], m6DE8[12];    /* 0x6DB8 */
} G;

typedef struct {
    char pad0[0x6E];
    unsigned char b6E;             /* 0x6E */
} Stage;

register G *g asm("r14");

extern float D_5819BC[];
extern Stage *D_58FD90;
extern void F_2078(float *);
extern void F_20D4(float *);
extern void F_21C0(void *);
extern void F_2610(float, float, float);
extern void F_8238(unsigned short), F_81F4(unsigned short), F_81B0(unsigned short);
extern void F_67B18(int, int, int);
extern void F_6B3C(int);
extern void F_8D94(Vec *);
extern float F_44860(float, float);

void F_6B6D4(Part *a, Part *b)
{
    Vec v;
    int n;

    if (g->w5FAC & 1) {
        if (b->b12 == 1)
            F_2078(g->w5FB0);
        else
            F_2078(g->w5FB4);
        if (b->b10 != 0)
            F_2610(b->f20, b->f24, b->f28);
        if (g->bB8 == 7 && (g->w0 & 0x2000000))
            F_2610(0.0f, 0.0f, 0.22f);
        F_8238(b->h1E);
        F_81F4(b->h1C);
        F_81B0(b->h1A);
        F_20D4(D_5819BC);
        F_67B18(0, g->b8 * 8, -1);
        if (g->w5FAC & 0x20)
            F_6B3C(b->s6);
        else
            F_6B3C(b->s4);
        if (D_58FD90->b6E != 0) {
            F_2078(g->m6DB8);
            F_21C0(D_5819BC);
            F_8D94(&v);
            if (F_44860(v.x, v.z) < 0.0 || g->b604E != 0) {
                F_2078(g->m6DE8);
                F_21C0(D_5819BC);
            }
            if (g->w5FAC & 0x20)
                n = b->sE;
            else
                n = b->sC;
            if (n > 0)
                F_6B3C(n);
        }
    } else if (b->b11 >= 0) {
        float (*m)[12] = g->m6338;

        F_2078(m[b->b11]);
        if (b->b10 != 0) {
            F_2610(a->f20, a->f24, a->f28);
            F_8238(a->h18);
            F_81F4(a->h16);
            F_81B0(a->h14);
        }
        F_2610(b->f20, b->f24, b->f28);
        F_8238(b->h18);
        F_81F4(b->h16);
        F_81B0(b->h14);
        F_20D4(D_5819BC);
        F_67B18(0, g->b8 * 8, -1);
        F_6B3C(b->s2);
        if (D_58FD90->b6E != 0) {
            F_2078(g->m6DB8);
            F_21C0(D_5819BC);
            F_8D94(&v);
            if (F_44860(v.x, v.z) < 0.0 || g->b604E != 0) {
                F_2078(g->m6DE8);
                F_21C0(D_5819BC);
            }
            n = b->sA;
            if (n > 0)
                F_6B3C(n);
        }
    }
}
