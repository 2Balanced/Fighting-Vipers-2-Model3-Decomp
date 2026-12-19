/* FUNC 0x48814 0x5C */
typedef struct {
    char pad0[0x4C];
    unsigned char type;              /* 0x4C */
    char pad1[0x6C - 0x4D];
    int state;                       /* 0x6C */
    int flags;                       /* 0x70 */
    int mode;                        /* 0x74 */
} G;

register G *g asm("r14");
extern void F_4865C(void);

void F_48814(void)
{
    unsigned char t = g->type;

    if (g->mode & 0x20000000) {
        if (t == 0x10)
            return;
    }
    if (t == 0x18)
        return;
    if (g->state < 0 && (g->flags & 0x2000))
        return;
    F_4865C();
}
