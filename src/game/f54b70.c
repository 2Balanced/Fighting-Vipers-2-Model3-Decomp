/* FUNC 0x54B70 0x4C */
typedef struct {
    int flags;                      /* 0x0 */
    char pad[0x2388 - 0x4];
    float f;                        /* 0x2388 */
} G;

register G *g asm("r14");
extern unsigned char D_58FDAF, D_58FDB0;
extern void F_54C1C(G *, float);

void F_54B70(void)
{
    if (D_58FDAF | D_58FDB0)
        return;
    if (g->flags & 0x40)
        F_54C1C(g, g->f);
}
