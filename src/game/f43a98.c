/* FUNC 0x43A98 0x28 */
typedef struct {
    char pad0[0x1A56];
    unsigned short f1a56;   /* 0x1A56 */
    unsigned short f1a58;   /* 0x1A58 */
    unsigned short f1a5a;   /* 0x1A5A */
    unsigned short f1a5c;   /* 0x1A5C */
} Globals;

register Globals *g asm("r14");

typedef struct {
    char head[4];
    unsigned short a, b, c, d;
} Cmd;

Cmd *F_43A98(Cmd *c)
{
    g->f1a56 = c->a;
    g->f1a58 = c->b;
    g->f1a5c = c->c;
    g->f1a5a = c->d;
    return c + 1;
}
