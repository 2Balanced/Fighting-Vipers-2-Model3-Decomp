/* FUNC 0x4F45C 0x78 */
typedef struct {
    char pad0[0x54];
    unsigned char b54;              /* 0x54 */
    char pad55[0x124 - 0x55];
    int w124;                       /* 0x124 */
} G14;

typedef struct {
    char pad0[0x5E];
    short s5E;                      /* 0x5E */
    char pad60[0x1A00 - 0x60];
    int w1A00;                      /* 0x1A00 */
    char pad1A04[0x1A48 - 0x1A04];
    short s1A48;                    /* 0x1A48 */
    char pad1A4A[0x6059 - 0x1A4A];
    unsigned char b6059;            /* 0x6059 */
    unsigned char b605A;            /* 0x605A */
} G15;

register G14 *g14 asm("r14");
register G15 *g15 asm("r15");

/* Unless b54 is 0x17: when w124 is not negative it is replaced by w1A00,
   with bits 0x2000000 and 0x4000000 added for the two flags; then, if there
   was nothing to copy or w124 was negative, both are cleared once s1A48 is
   no more than s5E. w124 is read at its declaration, before the 0x17 test:
   that is why its load sits above the beqlr. */
void F_4F45C(void)
{
    int v = g14->w124;
    int w;

    if (g14->b54 == 0x17)
        return;
    if (v >= 0) {
        w = g15->w1A00;
        g14->w124 = w;
        if (g15->b6059)
            g14->w124 |= 0x2000000;
        if (g15->b605A)
            g14->w124 |= 0x4000000;
        if (w == 0)
            return;
    }
    if (g15->s1A48 <= g15->s5E) {
        g14->w124 = 0;
        g15->w1A00 = 0;
    }
}
