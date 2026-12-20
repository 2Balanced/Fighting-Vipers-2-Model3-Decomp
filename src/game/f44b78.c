/* FUNC 0x44B78 0x5C */
/* DATA 0x2749E0 */
typedef struct {
    char pad0[0x10];
    float x;                        /* 0x10 */
    char pad1[0x18 - 0x14];
    float y;                        /* 0x18 */
    char pad2[0xEB8 - 0x1C];
    int n;                          /* 0xEB8 */
    float vx;                       /* 0xEBC */
    float vy;                       /* 0xEC0 */
} G;

register G *g asm("r14");

float D_2749E0 = 0.7;

void F_44B78(void)
{
    if (g->n == 0)
        return;
    g->x += g->vx;
    g->y += g->vy;
    g->n--;
    g->vx *= D_2749E0;
    g->vy *= D_2749E0;
}
