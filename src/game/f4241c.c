/* FUNC 0x4241C 0x34 */
typedef struct {
    char pad0[0x70];
    unsigned int f70;       /* 0x70 */
} Globals;

register Globals *g asm("r14");

typedef struct {
    char pad0[3];
    unsigned char on;       /* 0x03 */
} Cmd;

void F_4241C(void *a, void *b, Cmd **c)
{
    Cmd *p = *c;

    if (p->on == 1)
        g->f70 |= 0x10;
    else
        g->f70 &= ~0x10;
    p++;                    /* not *c = p + 1: that adds into r0 */
    *c = p;
}
