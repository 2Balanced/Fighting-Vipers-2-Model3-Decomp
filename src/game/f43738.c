/* FUNC 0x43738 0x40 */
typedef struct {
    char pad0[0x19E8];
    int f19e8;              /* 0x19E8 */
    char pad1[0x1A6C - 0x19EC];
    short f1a6c;            /* 0x1A6C */
    char pad2[2];
    unsigned char f1a70;    /* 0x1A70 */
    char pad3[0x1A88 - 0x1A71];
    unsigned char f1a88;    /* 0x1A88 */
    unsigned char f1a89;    /* 0x1A89 */
    char pad4[0x5DEC - 0x1A8A];
    int f5dec;              /* 0x5DEC */
} Globals;

register Globals *g asm("r14");

typedef struct {
    unsigned char op, b1, b2, b3;
    unsigned short h4, h6;
} Cmd;

/* Statement order found by search: the scheduler puts the f5dec store before the
   f1a89 one, though the source has them the other way round. */
Cmd *F_43738(Cmd *c)
{
    g->f19e8 = c->h4;
    g->f1a6c = -c->h6;
    g->f1a70 = c->b1;
    g->f1a88 = c->b3;
    g->f1a89 = c->b2;
    g->f5dec++;
    return c + 1;
}
