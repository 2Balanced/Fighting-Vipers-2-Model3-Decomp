/* FUNC 0x4431C 0x38 */
typedef struct {
    char pad[0x6078];
    unsigned char out;        /* 0x6078 */
    char pad2[3];
    unsigned char flags;      /* 0x607C */
    unsigned char flags2;     /* 0x607D */
} G;

register G *g asm("r14");

void F_4431C(void)
{
    if (g->flags & 1) {
        if (g->flags & 2)
            g->out = 3;
        else
            g->out = 0;
    }
    g->flags = 0;
    g->flags2 = 0;
}
