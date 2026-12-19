/* FUNC 0x4248C 0x2C */
typedef struct {
    unsigned int f0;        /* 0x00: one bit per entry, bit 31 first */
} Globals;

register Globals *g asm("r14");

void F_4248C(void *a, void *b, unsigned char **c)
{
    unsigned char *q = *c;
    unsigned char n = q[3];

    g->f0 &= ~(1 << (31 - n));
    *c = q + 4;
}
