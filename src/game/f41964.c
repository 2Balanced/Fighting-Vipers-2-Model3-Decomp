/* FUNC 0x41964 0x2C */
typedef struct {
    char pad[0x6C];
    unsigned int mask;
} G;
register G *g asm("r14");

void F_41964(int a, int b, void **pp)
{
    unsigned char *e = *(unsigned char **)pp;

    g->mask |= 1 << (31 - e[3]);
    *pp = e + 4;
}
