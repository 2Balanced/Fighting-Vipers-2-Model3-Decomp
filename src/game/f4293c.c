/* FUNC 0x4293C 0x4C */
typedef struct {
    char pad0[0x4C];
    unsigned char mode;          /* 0x4C */
    char pad1[0x5E - 0x4D];
    short a;                     /* 0x5E */
    char pad2[0xE8 - 0x60];
    int flags;                   /* 0xE8 */
    char pad3[0x1A28 - 0xEC];
    short b;                     /* 0x1A28 */
    char pad4[0x1A42 - 0x1A2A];
    short c;                     /* 0x1A42 */
    char pad5[0x1A72 - 0x1A44];
    unsigned char d;             /* 0x1A72 */
} G;

register G *g asm("r14");

void F_4293C(void)
{
    short v;

    if (g->mode != 7)
        return;
    if (!(g->flags & 2))
        return;
    if (!(g->d & 2))
        return;
    v = g->a;
    if (v >= g->b)
        g->c = v;
    else
        g->c = v + 10;
}
