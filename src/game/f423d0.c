/* FUNC 0x423D0 0x4C */
typedef struct {
    char pad[3];
    unsigned char type;         /* 0x3 */
    unsigned short a;           /* 0x4 */
    unsigned short b;           /* 0x6 */
    int c;                      /* 0x8 */
} Item;

typedef struct {
    char pad0[0x70];
    int flags;                  /* 0x70 */
    char pad1[0xE88 - 0x74];
    int e88;                    /* 0xE88 */
    char pad2[0xEEA - 0xE8C];
    unsigned short eea;         /* 0xEEA */
    unsigned short eec;         /* 0xEEC */
} G;

register G *g asm("r14");

void F_423D0(int a, int b, Item **pp)
{
    Item *p = *pp;

    if (p->type == 1)
        g->flags |= 4;
    else
        g->flags &= ~4;
    g->eec = p->a;
    g->eea = p->b;
    g->e88 = p->c;
    p++;
    *pp = p;
}
