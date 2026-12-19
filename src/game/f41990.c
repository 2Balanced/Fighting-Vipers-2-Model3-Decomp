/* FUNC 0x41990 0x2C */
typedef struct {
    char pad[0x6C];
    unsigned int mask;    /* 0x6C */
} G;
register G *g asm("r14");

void F_41990(int a, int b, char **pp)
{
    char *p = *pp;

    g->mask &= ~(1 << (31 - (unsigned char)p[3]));
    *pp = p + 4;
}
