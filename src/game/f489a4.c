/* FUNC 0x489A4 0x160 */
/* RODATA 0xA1AF4 */
typedef union {
    int w;
    unsigned char b;
} Word;

typedef struct {
    char pad0[0x48];
    Word u48;                      /* 0x48 */
    Word u4C;                      /* 0x4C */
    char pad50[0x5C - 0x50];
    short s5C;                     /* 0x5C */
    char pad5E[0x6C - 0x5E];
    int w6C;                       /* 0x6C */
    char pad70[0x80 - 0x70];
    int w80;                       /* 0x80 */
    int w84;                       /* 0x84 */
    char pad88[0xBA - 0x88];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xF4 - 0xBB];
    float fF4;                     /* 0xF4 */
    char padF8[0xF2A - 0xF8];
    unsigned char bF2A;            /* 0xF2A */
} G;

register G *g asm("r14");

extern void F_48B88(int, int, unsigned char);
extern void F_48B30(int, int);
extern int F_42E38(unsigned short);

void F_489A4(void)
{
    int b = g->w80;
    int c = g->w84;
    int a = g->u48.w;

    if (g->u48.b != g->u4C.b || !(g->w6C & 0x80000)) {
        g->bBA = 0;
        g->s5C = 0;
        if (b < 0)
            g->fF4 = 1.0f;
        else if (b & 0x40000000)
            g->fF4 = -1.0f;
        else
            g->fF4 = 0.0f;
        F_48B88(a, b, 0);
        return;
    }
    if (g->bBA == 0) {
        c &= 0xE0000000;
        b |= c;
        F_48B88(a, b, 1);
        return;
    }
    switch (g->bF2A) {
    case 1:
    case 3:
    case 4:
        if ((a & 0x1FFF) && !(b & 0x3000000)) {
            if (b & 0x10000000) {
                F_48B30(a, b);
            } else {
                g->u4C.w = a;
                g->w84 = b;
            }
            return;
        }
        break;
    default:
        if (!(a & 0x1FFF))
            return;
        if (!(b & 0x1000000)) {
            if (b & 0x10000000) {
                F_48B30(a, b);
                return;
            }
            if (b & 0x400000) {
                g->u4C.w = a;
                g->w84 |= b;
                return;
            }
            F_42E38(a & 0x1FFF);
        }
        break;
    }
    g->u4C.w = a;
    g->w84 = b;
}
