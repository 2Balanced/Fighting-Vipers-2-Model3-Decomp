/* FUNC 0x48760 0x4C */
typedef struct {
    char pad[0x40];
    unsigned short f40;   /* 0x40 */
} Sub;

typedef struct {
    char pad[0x48];
    unsigned char a;      /* 0x48 */
    char pad1[0x4C - 0x49];
    unsigned char b;      /* 0x4C */
    char pad2[0x8C - 0x4D];
    Sub *sub;             /* 0x8C */
    char pad3[0x603A - 0x90];
    short s;              /* 0x603A */
} G;

register G *g asm("r14");

extern void F_48678(unsigned short);

void F_48760(void)
{
    if (g->a != g->b && g->s == 0) {
        F_48678(g->sub->f40);
        g->s = 0x1e;
    }
}
