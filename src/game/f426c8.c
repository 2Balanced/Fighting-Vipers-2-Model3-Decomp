/* FUNC 0x426C8 0x34 */
typedef struct {
    char pad0[0x66];
    short f66;              /* 0x66 */
    short f68;              /* 0x68: limit for f66 */
} Globals;

register Globals *g asm("r14");

typedef struct {
    char pad0[3];
    unsigned char add;      /* 0x03 */
} Cmd;

void F_426C8(void *a, void *b, Cmd **c)
{
    Cmd *p = *c;
    short v = g->f66;

    v += p->add;
    if (v > g->f68)
        v = g->f68;
    g->f66 = v;
    p++;
    *c = p;
}
