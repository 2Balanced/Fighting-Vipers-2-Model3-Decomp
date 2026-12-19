/* FUNC 0x434F4 0x14 */
typedef struct {
    char pad[0x128];
    int a;    /* 0x128 */
    int b;    /* 0x12C */
} Globals;

register Globals *g asm("r14");

int F_434F4(void)
{
    g->a = 0;
    g->b = 0;
    return 0;
}
