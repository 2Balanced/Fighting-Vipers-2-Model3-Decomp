/* FUNC 0x4CE18 0x3C */
typedef struct {
    int a;              /* 0x00 */
    char pad0[0x48];
    int b;              /* 0x4C */
    char pad1[0x0E];
    short c;            /* 0x5E */
    char pad2[0x0C];
    int d;              /* 0x6C */
    char pad3[0x19B8];
    short e;            /* 0x1A28 */
    char pad4[0x906];
    int f;              /* 0x2330 */
    char pad5[0x3AC0];
    int g;              /* 0x5DF4 */
} Globals;

register Globals *g asm("r14");

void F_4CE18(void)
{
    if (g->c >= g->e) {
        g->g = 0;
        g->f = 0;
        g->b = 0;
        g->a &= ~0x08000000;
        g->d &= 0x7FFFFFFF;
    }
}
