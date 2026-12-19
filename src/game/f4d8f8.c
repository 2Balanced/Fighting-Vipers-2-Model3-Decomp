/* FUNC 0x4D8F8 0x60 */
typedef struct {
    int flags;              /* 0x0 */
    char pad0[0x44];
    int a;                  /* 0x48 */
    int b;                  /* 0x4C */
    char pad50[0xE];
    short c;                /* 0x5E */
    char pad60[0x19D0];
    short d;                /* 0x1A30 */
    char pad1A32[0x906];
    int e;                  /* 0x2338 */
    char pad233C[0xC];
    short f;                /* 0x2348 */
    char pad234A[0x3AAA];
    int g;                  /* 0x5DF4 */
} Globals;

register Globals *g asm("r14");

void F_4D8F8(void)
{
    int v;

    if (g->c < g->d) {
        v = g->b;
        if (v & 0x10000) {
            v = g->g;
            if (v != 0) {
                g->a = v;
                g->g = 0;
            }
        }
    } else {
        g->g = 0;
        g->b = 0;
        g->e = 0;
        g->f = 0;
        g->flags &= ~0x08000000;
    }
}
