/* FUNC 0x42460 0x2C */
typedef struct {
    unsigned int bits;
} Bitset;
register Bitset *bs asm("r14");

void F_42460(int a, int b, unsigned char **pp)
{
    unsigned char *p = *pp;

    bs->bits |= 1 << (31 - p[3]);
    *pp = p + 4;
}
