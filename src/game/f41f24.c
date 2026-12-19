/* FUNC 0x41F24 0x3C */
typedef struct {
    unsigned int f0;        /* 0x00 */
    char pad0[0x6C - 4];
    unsigned int f6c;       /* 0x6C */
    char pad1[0x1A6C - 0x70];
    short f1a6c;            /* 0x1A6C */
} Globals;

register Globals *g asm("r14");

typedef struct {
    char op[4];
    short v;                /* 0x04 */
    char pad[2];
} Cmd;

void F_41F24(void *a, void *b, Cmd **c)
{
    Cmd *p = *c;
    short v = p->v;

    if (g->f0 & 0x2000000)
        v = -v;
    g->f1a6c = -v;
    g->f6c |= 0x2000000;
    p++;
    *c = p;
}
