/* FUNC 0x48EB4 0x140 */
typedef struct {
    char pad0[0x48];
    union { unsigned char b[4]; int w; } u48;  /* 0x48 */
    union { unsigned char b[4]; int w; } u4C;  /* 0x4C */
    char pad50[0x6C - 0x50];
    int w6C, w70;                  /* 0x6C */
} Player;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_4865C(void);

void F_48EB4(void)
{
    int a, b;
    int a23, a21, b21, b22;
    unsigned char x, y;

    if (g->w6C < 0)
        return;
    if (g->w70 & 0x2000)
        return;
    a = g->u48.w;
    b = g->u4C.w;
    a23 = (a >> 23) & 1;
    a21 = (a >> 21) & 1;
    y = g->u4C.b[1] & 0xF;
    x = g->u48.b[1] & 0xF;
    b21 = (b >> 21) & 1;
    b22 = (b >> 22) & 1;
    if (g->u48.b[0] != g->u4C.b[0]) {
        F_4865C();
        return;
    }
    if (!b22 && x != y) {
        if (b21) {
            if ((x == 1 && y == 3) || (x == 3 && y == 1)) {
                a |= 0x400000;
                g->u48.w = a;
            }
        }
        F_4865C();
    } else if (b22 && x == y) {
        if (!b21 && a21) {
            b |= 0x200000;
            g->u4C.w = b;
        }
    } else {
        if (a23)
            b |= 0x800000;
        else
            b &= ~0x800000;
        g->u4C.w = b;
    }
}
