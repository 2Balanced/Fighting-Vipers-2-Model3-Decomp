/* FUNC 0x48678 0x28 */
extern void F_42E38(void);

typedef struct {
    char pad[0x48];
    int a;      /* 0x48 */
    int b;      /* 0x4C */
} G;
register G *g asm("r14");

void F_48678(void)
{
    F_42E38();
    g->b = g->a;
}
