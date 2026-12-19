/* FUNC 0x41B70 0x1D0 */
typedef struct {
    char pad0[3];
    unsigned char b3;              /* 0x3 */
    unsigned short h4, h6, h8;     /* 0x4 */
    char padA[2];
} Cmd;                             /* 0xC */

typedef struct {
    unsigned char b0, b1, b2, b3;
    int w4, w8, wC, w10, w14, w18, w1C;
} Rec;                             /* 0x20 */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x1BA - 4];
    unsigned char b1BA;            /* 0x1BA */
    char pad1BB[0x19F0 - 0x1BB];
    int w19F0;                     /* 0x19F0 */
    char pad19F4[0x1B18 - 0x19F4];
    Rec a1B18[0x40];               /* 0x1B18 */
    char pad2318[2];
    signed char b231A, b231B, b231C, b231D, b231E; /* 0x231A */
} Player;

register Player *g asm("r14");

void F_41B70(int a, int b, Cmd **pp)
{
    Rec t;
    signed char i = g->b231A;
    signed char j = g->b231C;
    Cmd *c = *pp;
    unsigned char v = 0;
    int hit = 0;
    unsigned short m = c->h6;
    unsigned short n;
    unsigned char k;
    unsigned short x, y;

    while (i != j) {
        i &= 0x3F;
        t = g->a1B18[i];
        n = t.b2 & 0xF;
        v = t.b0;
        if ((n & m) == m) {
            hit = 1;
            break;
        }
        if (n & 4)
            break;
    }
    if (hit) {
        hit = 0;
        v &= 0xF0;
        k = c->b3;
        n = c->h4;
        if (g->w0 & 0x40000000) {
            x = 0x80;
            y = 0x40;
        } else {
            x = 0x40;
            y = 0x80;
        }
        if (k != 0) {
            if (k == 0x17)
                n = x;
            else if (k == 0x16)
                n = y;
            else
                n = 1 << k;
            if (v & n)
                hit = 1;
            n = 0;
        }
        if (n != 0) {
            if (n & 0x100)
                n |= 0x100;
            if (n & 0x200)
                n |= 0x200;
            n &= 0xFF;
            if (v == n)
                hit = 1;
        }
        if (hit) {
            g->b1BA = 0x1F;
            g->w19F0 = c->h8;
            g->b231E = g->b231D = g->b231B = (i + 1) & 0x3F;
        }
    }
    *pp = ++c;
}
