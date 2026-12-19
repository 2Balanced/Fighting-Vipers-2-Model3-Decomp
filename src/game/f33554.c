/* FUNC 0x33554 0x3C */
/* Packs a command word (2-bit kind, 4-bit unit, 24-bit word address) for F_33418. */
extern void F_33418(unsigned int, void *, int);

void F_33554(int a, int b, int c, void *d, int e)
{
    F_33418((a << 30) | ((b & 0xF) << 26) | ((c & 0xFFFFFF) << 2), d, e);
}
