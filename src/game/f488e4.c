/* FUNC 0x488E4 0x68 */
typedef struct {
    char pad[0x4C];
    unsigned int flags;              /* 0x4C */
    char pad2[0x6C - 0x50];
    int v6c;                         /* 0x6C */
    unsigned int v70;                /* 0x70 */
} G;

register G *g asm("r14");

extern void F_4865C(void);

void F_488E4(void)
{
    int b = g->v6c;
    unsigned int a = g->v70;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if ((a & 0x200000) || (b >= 0 && !(a & 0x2000)))
            F_4865C();
        else if (b & 4)
            return;
        g->flags |= 0x20000;
    }
}
