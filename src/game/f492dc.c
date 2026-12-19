/* FUNC 0x492DC 0x88 */
/* RODATA 0xA1B20 */
typedef struct {
    char pad0[0x58];
    float f58;                    /* 0x58 */
    char pad1[2];                 /* 0x5C-0x5D */
    short s5E;                    /* 0x5E */
    char pad2[0x19C8];            /* 0x60-0x1A27 */
    short s1A28;                  /* 0x1A28 */
} G14;

typedef struct {
    char pad0[0x1AE8];
    int i1AE8;                    /* 0x1AE8 */
    char pad1[0x1C];              /* 0x1AEC-0x1B07 */
    unsigned short us1B08;        /* 0x1B08 */
    unsigned short us1B0A;        /* 0x1B0A */
} G15;

register G14 *g14 asm("r14");
register G15 *g15 asm("r15");

void F_492DC(void)
{
    if (g15->i1AE8 & 0x800000) {
        short a = g14->s1A28;
        short b = g14->s5E;
        short range = (short)(g15->us1B0A - g15->us1B08);
        if (b < a) {
            if (range > 1) {
                a = b + (short)(a - b) / (range - 1);
            }
            g14->f58 = (float)a;
            g14->s5E = a;
        }
    }
}
