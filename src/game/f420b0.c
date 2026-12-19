/* FUNC 0x420B0 0x2C */
typedef struct {
    char pad0[0x70];
    unsigned int f70;       /* 0x70: one bit per entry, bit 31 first */
} Globals;

register Globals *g asm("r14");

void F_420B0(void *a, void *b, unsigned char **c)
{
    unsigned char *q = *c;
    unsigned char n = q[3];

    g->f70 &= ~(1 << (31 - n));     /* rotlw of -2 */
    *c = q + 4;
}
