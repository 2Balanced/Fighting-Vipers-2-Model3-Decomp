/* FUNC 0x4226C 0x24 */
typedef struct {
    char pad[0x5DD0];
    unsigned char flags;   /* 0x5DD0 */
    unsigned char type;    /* 0x5DD1 */
} Globals;

register Globals *g asm("r14");

void F_4226C(int a, int b, char **pp)
{
    char *p = *pp;
    unsigned char t = p[3];

    g->flags |= 2;
    g->type = t;
    *pp = p + 4;
}
