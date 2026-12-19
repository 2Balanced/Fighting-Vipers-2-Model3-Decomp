/* FUNC 0x43898 0x18 */
typedef struct {
    char pad[0x1A3C];
    unsigned short a;   /* 0x1A3C */
    unsigned short b;   /* 0x1A3E */
} Globals;

register Globals *g asm("r14");

char *F_43898(char *p)
{
    g->a = p[2];
    g->b = p[3];
    return p + 4;
}
