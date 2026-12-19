/* FUNC 0x43A50 0x28 */
typedef struct {
    char pad0[0x1A4E];
    unsigned short f1a4e;   /* 0x1A4E */
    unsigned short f1a50;   /* 0x1A50 */
    unsigned short f1a52;   /* 0x1A52 */
    char pad1[0x36];
    unsigned char f1a8a;    /* 0x1A8A */
} Globals;

register Globals *g asm("r14");

typedef struct { unsigned char op, b; unsigned short x, y, z; } Cmd;

Cmd *F_43A50(Cmd *c)
{
    g->f1a4e = c->x;
    g->f1a50 = c->y;
    g->f1a52 = c->z;
    g->f1a8a = c->b;
    return c + 1;
}
