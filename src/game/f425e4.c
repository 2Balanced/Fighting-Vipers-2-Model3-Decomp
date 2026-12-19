/* FUNC 0x425E4 0x2C */
typedef struct {
    char pad[3];
    unsigned char bit;
} Entry;

register unsigned int *g asm("r14");

void F_425E4(int a, int b, Entry **pp)
{
    Entry *e = *pp;
    unsigned int val = g[0x5DF8 / 4];
    g[0x5DF8 / 4] = val & ~(1u << (31 - e->bit));
    *pp = e + 1;
}
