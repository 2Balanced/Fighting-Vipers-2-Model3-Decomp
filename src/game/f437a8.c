/* FUNC 0x437A8 0x14 */
typedef struct {
    char pad[0x128];
    int a;    /* 0x128 */
    int b;    /* 0x12C */
} Globals;

register Globals *g asm("r14");

int F_437A8(char *p)
{
    p += 4;
    g->a = p;
    g->b = p;
    return 0;
}
