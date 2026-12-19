/* FUNC 0x487E4 0x30 */
typedef struct {
    char pad[0x1A6];
    short a;   /* 0x1A6 */
    short b;   /* 0x1A8 */
} G;
register G *g asm("r14");

extern void F_4865C(void);

void F_487E4(void)
{
    if (g->b != g->a)
        F_4865C();
}
