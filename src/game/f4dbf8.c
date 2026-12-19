/* FUNC 0x4DBF8 0x1BC */
/* RODATA 0xA1DC4 */
typedef struct {
    char pad0[0x5C];
    unsigned short h5C;            /* 0x5C */
    char pad5E[4];
    unsigned short h62;            /* 0x62 */
    char pad64[0xEA - 0x64];
    unsigned short hEA;            /* 0xEA */
} Moves;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x4C - 4];
    int w4C;                       /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[4];
    int w74;                       /* 0x74 */
    char pad78[0x8C - 0x78];
    Moves *p8C;                    /* 0x8C */
    char pad90[0xBA - 0x90];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x1A28 - 0xBB];
    unsigned short h1A28;          /* 0x1A28 */
    char pad1A2A[0x1A30 - 0x1A2A];
    short s1A30;                   /* 0x1A30 */
} Player;

register Player *g asm("r14");

extern int F_42E38(unsigned short);
extern unsigned char F_4DDB4(short, short);

void F_4DBF8(unsigned char a, unsigned char b)
{
    int f = (g->w6C >> 2) & 1;
    Moves *p = g->p8C;
    int v, n;
    short lo, hi;

    if (b) {
        int st = g->w0;

        if (a) {
            if (!(g->w74 & 0x20000000)) {
                if (f == 0)
                    g->w4C = 0x3000000;
                else
                    g->w4C = 0x1000000;
            } else if (st < 0) {
                if (f == 0)
                    F_42E38(p->h5C);
                else {
                    F_42E38(p->hEA);
                    g->s5E = 3;
                    g->f58 = 3.0f;
                }
            }
        } else if (st < 0)
            F_42E38(p->h62);
        return;
    }
    v = g->w4C;
    if (v & 0x800000) {
        if (f != 0) {
            if (p->hEA && a) {
                lo = 0xC;
                hi = 0xF;
            } else
                lo = hi = g->h1A28 + 1;
        } else if (v & 0x400000) {
            lo = 0x12;
            hi = 0x15;
        } else if (v & 0x200000) {
            lo = 8;
            hi = 0x14;
        } else {
            lo = 0x14;
            hi = 0x1E;
        }
        if (F_4DDB4(lo, hi)) {
            g->bBA = 0;
            n = a ? 0x32910000 : 0x32930000;
            if (v & 0x200000)
                n |= 0x200000;
            g->w4C = n;
            return;
        }
    }
    if (g->s5E >= g->s1A30)
        g->w4C = 0;
}
