/* FUNC 0x41D50 0x2C */
typedef struct {
    char pad[0x6C];
    unsigned int mask;    /* 0x6C */
} Regs;

register Regs *r asm("r15");

void F_41D50(int a, int b, unsigned char **pp)
{
    unsigned char *p = *pp;

    r->mask &= ~(1 << (31 - p[3]));
    *pp = p + 4;
}
