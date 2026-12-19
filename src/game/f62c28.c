/* FUNC 0x62C28 0x2AC */
typedef struct {
    char pad0[0x54];
    unsigned int w54, w58, w5C, w60;    /* 0x54 */
    char pad64[0x7E - 0x64];
    short s7E, s80, s82;           /* 0x7E */
    unsigned short h84[3];         /* 0x84 */
    unsigned short h8A[3];         /* 0x8A */
    unsigned char b90, b91, b92, b93;  /* 0x90 */
    signed char b94;               /* 0x94 */
    unsigned char b95, b96, b97;
    unsigned char b98[8];          /* 0x98 */
    unsigned char bA0[8];          /* 0xA0 */
    unsigned char bA8[8];          /* 0xA8 */
} Obj;

typedef struct {
    char pad0[0x4C];
    unsigned char b4C;             /* 0x4C */
    char pad4D[0x6C - 0x4D];
    unsigned int w6C, w70;         /* 0x6C */
    char pad74[0x6053 - 0x74];
    unsigned char b6053, b6054;    /* 0x6053 */
} G;

register Obj *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern unsigned char D_58145C, D_580F00;

#define min(a, b) (short)((a) < (b) ? (a) : (b))

void F_62C28(void)
{
    unsigned short a, b, c, e;
    unsigned char i, *p, *q;
    unsigned short *s, *d;
    unsigned short lim = 0xFF;
    unsigned int f;

    cur->bA8[0] = cur->b98[0];
    cur->bA8[1] = cur->b98[1];
    cur->bA8[2] = cur->b98[2];
    cur->bA8[3] = cur->b98[3];
    cur->bA8[4] = cur->b98[4];
    cur->bA8[5] = cur->b98[5];
    cur->bA8[6] = cur->b98[6];
    cur->bA8[7] = cur->b98[7];
    f = cur->w54;
    if (!(f & 1) && !(cur->w60 & 4))
        cur->w60 |= 1;
    if (D_58145C > 2) {
        a = cur->bA8[0];
        b = cur->bA8[1];
        if (f & 0x20) {
            a += 0x30;
            b += 0x30;
        }
        if (f & 0x80)
            a += 0x20;
        if (f & 0x9000100)
            a += 0x10;
        if (g2->w70 & 0x10000)
            b += 0x20;
        if (g->w6C & 4) {
            a += 0x20;
            b = 0;
        }
        if (g2->w6C & 4)
            b = 0;
        if (g2->b4C == 0x2B && cur->b94 > 0xE) {
            a = 0;
            b += 0x20;
        }
        cur->bA8[0] = min(a, lim);
        cur->bA8[1] = min(b, lim);
    }
    if (f & 0x20)
        cur->s80 = cur->s7E = 0;
    c = cur->bA8[7];
    if (g->b6054 != 0)
        c -= g->b6054 * (cur->b94 << 3);
    cur->bA8[7] = min(c, lim);
    e = cur->bA8[2];
    if (g->b6053 != 0)
        e += g->b6053 * (cur->b94 << 3);
    if (g->w6C & 4)
        e = 0;
    cur->bA8[2] = min(e, lim);
    if (D_580F00 & 0x80) {
        for (p = cur->bA0, q = cur->bA8, i = 0; i < 8; i++, p++, q++) {
            if (*p != 0)
                *q = *p;
        }
        for (s = cur->h8A, d = cur->h84, i = 0; i < 3; i++, s++, d++) {
            if (*s != 0)
                *d = *s;
        }
    }
}
