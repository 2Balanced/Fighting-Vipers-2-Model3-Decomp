/* FUNC 0x4269C 0x2C */
typedef struct {
    char pad[0x6060];
    unsigned int mask;
} Globals;

register Globals *g asm("r14");

void F_4269C(int a, int b, unsigned char **pp)
{
    unsigned char *p = *pp;

    g->mask &= ~(1 << (31 - p[3]));
    *pp = p + 4;
}
