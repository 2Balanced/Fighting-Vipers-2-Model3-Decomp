/* FUNC 0x4CE54 0x78 */
typedef struct {
    char pad[0x48];
    int a;                          /* 0x48 */
    char pad1[0x4D - 0x4C];
    unsigned char b;                /* 0x4D */
    unsigned short c;               /* 0x4E */
    char pad2[0x6C - 0x50];
    int d;                          /* 0x6C */
    char pad3[0xE8 - 0x70];
    int e;                          /* 0xE8 */
} G;

register G *g asm("r14");

extern unsigned short *F_411CC(int, int);
extern void F_4CE18(void);

/* With d's 0x40800000 bits at 0x800000 and e's bit 2 set, looks up entry
   0x16 for c (F_411CC) and sets a to the entry's second halfword plus a base
   built from b; otherwise F_4CE18. The base is a variable of its own: in one
   expression the compiler reassociates the sum and adds the constant last
   (0xC004000 + p[1] + (b << 16) gives the same code). */
void F_4CE54(void)
{
    unsigned short *p;

    if ((g->d & 0x40800000) == 0x800000 && (g->e & 2) && (p = F_411CC(g->c, 0x16)) != 0) {
        int base = (g->b << 16) + 0xC004000;

        g->a = p[1] + base;
    } else
        F_4CE18();
}
