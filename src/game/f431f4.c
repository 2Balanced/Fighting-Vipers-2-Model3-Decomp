/* FUNC 0x431F4 0x300 */
/* RODATA 0xA1558 */
/* DATA 0x274750 */
typedef struct {
    float lo, hi;
} Range;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 4];
    int w6C, w70;                  /* 0x6C */
    char pad74[0x90 - 0x74];
    float f90;                     /* 0x90 */
    char pad94[0xBB - 0x94];
    unsigned char bBB;             /* 0xBB */
    char padBC[0x1A0 - 0xBC];
    short s1A0;                    /* 0x1A0 */
    char pad1A2[0x19E0 - 0x1A2];
    int w19E0, w19E4;              /* 0x19E0 */
    char pad19E8[4];
    int w19EC;                     /* 0x19EC */
    char pad19F0[0x1A08 - 0x19F0];
    float f1A08, f1A0C, f1A10, f1A14; /* 0x1A08 */
    char pad1A18[0x1A20 - 0x1A18];
    float f1A20, f1A24;            /* 0x1A20 */
    short s1A28, s1A2A, s1A2C, s1A2E, s1A30, s1A32; /* 0x1A28 */
    char pad1A34[2];
    short s1A36, s1A38, s1A3A;     /* 0x1A36 */
    char pad1A3C[0x1A42 - 0x1A3C];
    short s1A42;                   /* 0x1A42 */
    char pad1A44[0x1A54 - 0x1A44];
    short s1A54;                   /* 0x1A54 */
    char pad1A56[4];
    short s1A5A;                   /* 0x1A5A */
    char pad1A5C[0x1A6A - 0x1A5C];
    short s1A6A, s1A6C;            /* 0x1A6A */
    char pad1A6E[0x1A73 - 0x1A6E];
    unsigned char b1A73, b1A74, b1A75, b1A76, b1A77, b1A78, b1A79, b1A7A, b1A7B, b1A7C, b1A7D;
    char pad1A7E[0x1A8A - 0x1A7E];
    unsigned char b1A8A;           /* 0x1A8A */
    char pad1A8B[0x1A90 - 0x1A8B];
    int w1A90, w1A94, w1A98, w1A9C; /* 0x1A90 */
    char pad1AA0[8];
    short s1AA8, s1AAA, s1AAC;     /* 0x1AA8 */
    char pad1AAE[0x5DD0 - 0x1AAE];
    unsigned char b5DD0;           /* 0x5DD0 */
    char pad5DD1[0x5DF8 - 0x5DD1];
    int w5DF8;                     /* 0x5DF8 */
    char pad5DFC[0x5E3C - 0x5DFC];
    int w5E3C;                     /* 0x5E3C */
    char pad5E40[0x5FAC - 0x5E40];
    int w5FAC;                     /* 0x5FAC */
    char pad5FB0[0x6056 - 0x5FB0];
    unsigned char b6056;           /* 0x6056 */
    char pad6057[0x6060 - 0x6057];
    int w6060;                     /* 0x6060 */
    char pad6064[0x608C - 0x6064];
    short s608C;                   /* 0x608C */
    char pad608E[0x609C - 0x608E];
    short s609C;                   /* 0x609C */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char *D_B4368[];
extern unsigned short *D_FF980008[];
extern unsigned char D_7AC38[], D_7AC04[];
extern Range D_7ACB4[];
extern void F_56F1C(void);

extern unsigned char *F_434F4();
extern unsigned char *F_43508();
extern unsigned char *F_43560();
extern unsigned char *F_43618();
extern unsigned char *F_43684();
extern unsigned char *F_43738();
extern unsigned char *F_43778();
extern unsigned char *F_43794();
extern unsigned char *F_437A8();
extern unsigned char *F_437BC();
extern unsigned char *F_43808();
extern unsigned char *F_4382C();
extern unsigned char *F_43878();
extern unsigned char *F_43898();
extern unsigned char *F_438B0();
extern unsigned char *F_439A4();
extern unsigned char *F_439AC();
extern unsigned char *F_439B4();
extern unsigned char *F_439BC();
extern unsigned char *F_43A48();
extern unsigned char *F_43A50();
extern unsigned char *F_43A78();
extern unsigned char *F_43A88();
extern unsigned char *F_43A90();
extern unsigned char *F_43A98();
extern unsigned char *F_43AC0();
extern unsigned char *F_43AC8();
extern unsigned char *F_43AE8();
extern unsigned char *F_43BBC();

/* The commands in the data of a move, by their first byte. Each sets something in the fighter's
   record and returns the address of the next one. */
unsigned char *(*D_274750[])(unsigned char *) = {
    F_434F4, F_43508, F_43560, F_43618, F_43684, F_43738, F_43778, F_43794, F_437A8, F_437BC,
    F_43808, F_4382C, F_43878, F_43898, F_438B0, F_439A4, F_439AC, F_439B4, F_439BC, F_43A48,
    F_43A50, F_43A78, F_43A88, F_43A90, F_43A98, F_43AC0, F_43AC8, F_43AE8, F_43BBC,
};

void F_431F4(short n)
{
    unsigned char *p;
    int f;

    g->s1A2A = 0;
    g->s1A6C = 0;
    g->s1A36 = 0;
    g->s1A5A = 0;
    g->s1A54 = 0;
    g->b1A77 = 0;
    g->s1A42 = 0;
    g->b1A7C = 0;
    g->w19EC = 0;
    g->b1A7D = 0;
    g->w5FAC = 0;
    g->s608C = 1;
    g->s609C = 1;
    g->b6056 = 0;
    g->bBB = 0;
    g->b1A8A = 0;
    g->w5DF8 = 0;
    g->b1A7A = 0;
    g->w6060 = 0;
    g->w5E3C = 0;
    g->b5DD0 = 0;
    g->b1A76 = 0;
    g->s1A32 = -1;
    g->f1A08 = 1.0f;
    g->f1A20 = 0;
    g->f1A24 = 0;
    if (n == 0)
        return;
    n--;
    p = D_B4368[n];
    g->w1A94 = g->w6C;
    g->w1A9C = g->w19E0;
    g->s1AAC = g->s1A30;
    g->s1A30 = g->s1A2E = g->s1A28 = *D_FF980008[n * 6];
    f = *(int *)p;
    g->w19E0 = f;
    f &= ~0x400;
    if (f & 0x2000000)
        g->s1A6C = -0x8000;
    if (f & 0x1000)
        f &= ~0x20000;
    g->w6C = f;
    g->w70 = g->w19E4 = *(int *)(p + 8);
    g->s1A38 = *(unsigned short *)(p + 4);
    g->s1A3A = *(unsigned short *)(p + 6);
    p += 0xC;
    do
        p = D_274750[*p](p);
    while (p != 0);
    if (!(g->w70 & 0x800))
        F_56F1C();
    if (g->w0 & 0x2000000) {
        g->s1A6C = -g->s1A6C;
        g->s1A6A = -g->s1A6A;
        g->b1A78 = D_7AC38[g->b1A78];
    }
    if (g->w19E0 & 0x800000) {
        short a = g->s1A2C;
        short b = g->s1A30;

        if (!(g2->w1A90 & 0x24000000)) {
            g->b1A73 = g->b1A7B;
            g->s1A0 = g->s1AAC - g->s1AA8;
            g->f1A14 = g->f1A10;
            if ((g->b1A7B = D_7AC04[g->b1A74]) != 0) {
                float len = 0;
                float fa, fb, x;
                short sa, sb;
                int k;
                float lo, hi;

                len *= 0.9;
                x = len / g->f90;
                sa = a << 8;
                sb = b << 8;
                fa = sa;
                fb = sb - sa;
                k = g->b1A75;
                lo = D_7ACB4[k].lo;
                hi = D_7ACB4[k].hi;
                x = x > hi ? hi : x < lo ? lo : x;
                g->f1A0C = x / fa;
                g->f1A10 = x / fb;
                return;
            }
        }
    }
    g->b1A7B = 0;
}
