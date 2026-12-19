/* FUNC 0x425B8 0x2C */
typedef struct {
    char pad[0x5DF8];
    unsigned int flags;
} Glo;

register Glo *g asm("r14");

void F_425B8(int a, int b, unsigned char **pp)
{
    unsigned char *p = *pp;

    g->flags |= 1 << (31 - p[3]);
    *pp = p + 4;
}
