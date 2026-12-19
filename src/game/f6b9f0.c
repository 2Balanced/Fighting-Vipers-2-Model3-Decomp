/* FUNC 0x6B9F0 0x58 */
typedef struct {
    char pad0[0xA0];
    int a;                          /* 0xA0 */
    char pad1[0x28];
    int b;                          /* 0xCC */
} Sub;

typedef struct {
    char pad0[0x5E44];
    Sub sub;                        /* 0x5E44 */
    char pad1[0x14C];
    int v;                          /* 0x6060 */
} Globals;

register Globals *g asm("r14");

extern void F_6BA48(int *, int);

void F_6B9F0(void)
{
    Sub *s = &g->sub;

    F_6BA48(&s->a, g->v & 0xF);
    F_6BA48(&s->b, (g->v >> 5) & 0xF);
}
