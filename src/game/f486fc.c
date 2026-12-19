/* FUNC 0x486FC 0x64 */
typedef struct {
    char pad[0x3A];
    unsigned short g;            /* 0x3A */
} Sub;

typedef struct {
    char pad0[0x48];
    unsigned char a;             /* 0x48 */
    char pad1[0x4C - 0x49];
    unsigned char b;             /* 0x4C */
    char pad2[0x6C - 0x4D];
    int c;                       /* 0x6C */
    int d;                       /* 0x70 */
    char pad3[0x8C - 0x74];
    Sub *e;                      /* 0x8C */
    char pad4[0x603A - 0x90];
    short f;                     /* 0x603A */
} G;

register G *g asm("r14");
extern void F_48678(unsigned short);

void F_486FC(void)
{
    unsigned short v;

    if (g->c < 0 && (g->d & 0x2000))
        return;
    if (g->a == g->b)
        return;
    if (g->f != 0)
        return;
    v = g->e->g;
    g->f = 0x1e;
    F_48678(v);
}
