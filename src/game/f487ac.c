/* FUNC 0x487AC 0x38 */
typedef struct {
    char pad[0x3E];
    short v;
} Sub;

typedef struct {
    char pad[0x48];
    unsigned char a;   /* 0x48 */
    char pad1[3];
    unsigned char b;   /* 0x4C */
    char pad2[0x3F];
    Sub *p;            /* 0x8C */
} G;

register G *g asm("r14");

extern void F_48678(short);

void F_487AC(void)
{
    if (g->a != g->b)
        F_48678(g->p->v);
}
