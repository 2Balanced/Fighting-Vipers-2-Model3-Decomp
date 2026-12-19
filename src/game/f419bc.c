/* FUNC 0x419BC 0x2C */
typedef struct {
    char pad[0x6C];
    unsigned int bits;
} G;
register G *g asm("r14");

void F_419BC(int a, int b, unsigned char **pp)
{
    unsigned char *p = *pp;

    g->bits ^= 1 << (31 - p[3]);
    *pp = p + 4;
}
