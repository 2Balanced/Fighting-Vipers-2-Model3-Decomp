/* FUNC 0x48118 0x38 */
typedef struct {
    char pad0[0xDBC];
    int fdbc;               /* 0xDBC */
    int fdc0;               /* 0xDC0 */
    char pad1[0x6338 - 0xDC4];
    int f6338;              /* 0x6338 */
} Globals;

register Globals *g asm("r14");

extern void transform_32_points(int *, int);

/* Swap fdbc and fdc0 (the temporary holds fdbc, not fdc0). */
void F_48118(void)
{
    int t = g->fdbc;

    g->fdbc = g->fdc0;
    g->fdc0 = t;
    transform_32_points(&g->f6338, g->fdbc);
}
