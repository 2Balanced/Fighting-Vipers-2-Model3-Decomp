/* FUNC 0x5479C 0xB0 */
/* RODATA 0xA2590 */
typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    char pad1[0x2388 - 0x70];
    float f2388;                   /* 0x2388 */
    char pad2[0x2390 - 0x238C];
    float f2390;                   /* 0x2390 */
    char pad3[0x6338 - 0x2394];
    float m6338;                   /* 0x6338 */
} G;

register G *g asm("r14");

extern void F_546F4(float *, float *);
extern unsigned char D_58FDAD;

int F_5479C(int a)
{
    int v = g->w6C;

    if (!(v & 0x8000) && ((v & 0x24000) || (v & 0x80040000) == 0x80040000))
        return a;
    F_546F4(&g->m6338, &g->f2390);
    g->f2388 = 1.0 / D_58FDAD;
    return a | 0x40;
}
