/* FUNC 0x4D5B4 0x19C */
/* RODATA 0xA1DB0 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x4C - 0x1C];
    union {
        int w;
        unsigned char b;
    } u4C;                         /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0x94 - 0x74];
    float f94;                     /* 0x94 */
    char pad98[4];
    float f9C;                     /* 0x9C */
    char padA0[8];
    float fA8;                     /* 0xA8 */
    char padAC[0xBA - 0xAC];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x114 - 0xBB];
    float f114, f118, f11C, f120;  /* 0x114 */
    char pad124[0x19E0 - 0x124];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A6C - 0x19E4];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[0x1A7E - 0x1A6E];
    unsigned char b1A7E;           /* 0x1A7E */
    char pad1A7F[0x1AB8 - 0x1A7F];
    float f1AB8;                   /* 0x1AB8 */
    char pad1ABC[0x6057 - 0x1ABC];
    unsigned char b6057;           /* 0x6057 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_5817F4;
extern int F_42E38(unsigned short), F_42E60(unsigned short);

void F_4D5B4(signed char a)
{
    float v = g->f58 - D_5817F4 * 2.0;

    if (v > (float)(unsigned int)g->b1A7E && v > 0.0) {
        g->f58 = v;
        g->s5E = v;
        return;
    }
    g->f10 = g->f114;
    g->f18 = g->f118;
    g->f94 = g->f11C;
    g->f9C = g->f120;
    g->w70 |= 0x80000;
    g->w0 |= 0x80002000;
    g->w70 &= ~0x40000;
    g->bBA = 2;
    if (a == 0)
        g->b6057 = 2;
    else
        g->b6057 = 0;
    if (g->w19E0 & 0x800) {
        g->hC ^= 0x8000;
        g->w6C &= ~0x2000000;
    } else if (g->w6C & 0x2000000) {
        g->s1A6C = 0;
        g->w6C &= ~0x2000000;
    }
    if (g->u4C.b == 0x2D) {
        g->u4C.w = 0x29000524;
        F_42E38(0x524);
        g->f14 = g2->f1AB8 - g2->fA8 + g->fA8;
    } else {
        g->u4C.w = 0x29000523;
        F_42E60(0x523);
    }
}
