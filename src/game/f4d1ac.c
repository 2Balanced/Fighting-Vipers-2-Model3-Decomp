/* FUNC 0x4D1AC 0x94 */
typedef struct {
    int w0;                          /* 0x0 */
    char pad0[0x44];
    int w48;                         /* 0x48 */
    char pad1[2];
    unsigned short u4E;              /* 0x4E */
    char pad2[0xE];
    short s5E;                       /* 0x5E */
    char pad3[0xC];
    int w6C;                         /* 0x6C */
    char pad4[0x19C0];
    short s1A30;                     /* 0x1A30 */
    char pad5[0x4D];
    unsigned char b1A7F;             /* 0x1A7F */
} Globals;

register Globals *g asm("r14");

extern void F_42E38(unsigned short);

void F_4D1AC(void)
{
    unsigned char b;
    short v;

    b = g->b1A7F;
    v = g->s5E;
    if (b != 0 && v != b) {
        if (v <= b)
            return;
        g->w6C &= 0xFBFFFFFF;
        F_42E38(g->u4E);
        v = g->s5E;
        g->b1A7F = 0;
    }
    if (v > g->s1A30) {
        g->w0 |= 0x80002000;
        if (g->w6C & 0x10000000)
            g->w48 = 0x2000000;
        else
            g->w48 = 0x1000000;
    }
}
