/* FUNC 0x53424 0x60 */
typedef struct {
    int flags;                              /* 0x0 */
    char pad0[0x5C - 0x4];
    unsigned short w;                       /* 0x5C */
    char pad1[0x2380 - 0x5E];
    int a;                                  /* 0x2380 */
    int b;                                  /* 0x2384 */
    char pad2[0x5FAC - 0x2388];
    int c;                                  /* 0x5FAC */
} Globals;

register Globals *g asm("r14");

extern int *D_580D10;
extern int D_580CF8;
extern int F_5479C(int);
extern void F_503F8(void);
extern void F_53384(unsigned short);
extern void F_53A8C(void);

void F_53424(void)
{
    g->flags = F_5479C(g->flags & ~0x20);
    D_580D10 = &g->b;
    D_580CF8 = g->a;
    F_503F8();
    F_53384(g->w);
    if (g->c & 0x20)
        F_53A8C();
}
