/* FUNC 0x4BC2C 0x64 */
typedef struct {
    char pad0[0x14];
    float f14;        /* 0x14 */
    char pad1[0x34];
    int f4c;          /* 0x4C */
    char pad2[0x1C];
    int f6c;          /* 0x6C */
    char pad3[0x38];
    float fa8;        /* 0xA8 */
} G;

register G *g asm("r14");

extern void F_42E38(short);

void F_4BC2C(char *p, unsigned char b)
{
    int v = g->f4c;

    if (b == 0)
        v &= ~0x7C;
    if (g->f6c & 0x100) {
        p += 4;
        v |= 0x80;
    }
    g->f4c = v;
    F_42E38(*(short *)p);
    g->f14 = g->fa8;
}
