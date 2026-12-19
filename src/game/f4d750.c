/* FUNC 0x4D750 0x110 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x48 - 4];
    int w48;                       /* 0x48 */
    union {
        int w;
        unsigned short h[2];
    } u4C;                         /* 0x4C */
    char pad50[0x6C - 0x50];
    int w6C;                       /* 0x6C */
    char pad70[0x78 - 0x70];
    int w78, w7C;                  /* 0x78 */
    char pad80[0xBA - 0x80];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xE8 - 0xBB];
    int wE8;                       /* 0xE8 */
    char padEC[0x1AF4 - 0xEC];
    int w1AF4;                     /* 0x1AF4 */
    char pad1AF8[0x232C - 0x1AF8];
    int w232C, w2330;              /* 0x232C */
    char pad2334[0x5DF4 - 0x2334];
    int w5DF4;                     /* 0x5DF4 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_42E38(unsigned short);
extern void F_4CE18(void);

void F_4D750(void)
{
    int n = g->w232C;
    int m, k, t;

    switch (g->bBA) {
    case 0:
        g->w2330 = 0;
        g->w0 &= ~0x8000000;
        F_42E38(g->u4C.h[1]);
        g->bBA = 1;
        break;
    case 1:
        g->bBA = 2;
        break;
    case 2:
        m = g->u4C.w;
        if ((g->w78 & n) && !(m & 0x10000)) {
            g->w48 = g->w5DF4;
            g->w5DF4 = 0;
        } else {
            g->bBA = 3;
        }
        break;
    case 3:
        k = g->u4C.w;
        if ((g->wE8 & 2) && !(k & 0x20000) && (g->w7C & n)
            && !(g2->w1AF4 & 0x4000000) && (g->w6C & 0x40800000) == 0x800000) {
            t = g->w5DF4;
            g->w5DF4 = 0;
            g->w48 = t + 0x400000;
        } else {
            F_4CE18();
        }
        break;
    }
}
