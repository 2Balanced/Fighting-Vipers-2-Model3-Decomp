/* FUNC 0x4F3BC 0xA0 */
/* RODATA 0xA1EA8 */
typedef struct {
    char pad[0xE4];
    int f0E4;
} G14;

typedef struct {
    char pad[0x19EC];
    int f19EC;
    char pad2[0x1B10 - 0x19F0];
    unsigned short f1B10;
} G15;

register G14 *g14 asm("r14");
register G15 *g15 asm("r15");

void F_4F3BC(int a, int b, short c, double d)
{
    short s;
    int v;

    if ((b & 0x800000) == 0) return;
    if ((b & 0x40000000) == 0) return;
    if ((a & 0x800000) == 0) return;

    s = c - g15->f1B10;
    if (s > 0x1554) return;
    if (s < -0x1554) return;

    v = g15->f19EC & 0xC0FFFF00;
    if (d > 1.6) {
        v &= 0xFFF7FFFF;
        if (d > 1.8) {
            v &= 0xFFCBF5FF;
            if (d > 2.0)
                v &= 0xFFFCCFFF;
        }
    }
    g14->f0E4 = v;
}
