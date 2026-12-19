/* FUNC 0x43778 0x1C */
typedef struct {
    char pad[0x1A36];
    short a;        /* 0x1A36 */
    char pad2[0x34];
    short b;        /* 0x1A6C */
} Globals;

register Globals *g asm("r14");

short *F_43778(short *p)
{
    g->a = p[1];
    g->b = -p[2];
    return p + 4;
}
