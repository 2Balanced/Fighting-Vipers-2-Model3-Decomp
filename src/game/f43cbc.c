/* FUNC 0x43CBC 0x5C */
typedef struct {
    char pad[3];
    unsigned char id;      /* 0x3 */
    char pad2[4];
} Entry;

typedef struct {
    char pad[0x19DC];
    Entry *list;           /* 0x19DC */
    char pad2[0x1A77 - 0x19E0];
    unsigned char count;   /* 0x1A77 */
} G;

register G *g asm("r14");

Entry *F_43CBC(unsigned char type)
{
    Entry *p = g->list;
    unsigned char n = g->count;

    for (; n; n--) {
        if (type == p->id)
            return p;
        if ((type == 4) & (p->id == 1))
            return p;
        p++;
    }
    return 0;
}
