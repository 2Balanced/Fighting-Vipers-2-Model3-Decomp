/* FUNC 0x54BBC 0x60 */
/* RODATA 0xA25B8 */
typedef struct {
    int flags;                      /* 0x0 */
    char pad[0x238C - 0x4];
    float x;                        /* 0x238C */
} G;

register G *g asm("r14");

extern unsigned char D_58FDAF, D_58FDB0;
extern void F_54C1C(G *, float);

void F_54BBC(void)
{
    if (!(D_58FDAF | D_58FDB0) && (g->flags & 0x20))
        F_54C1C(g, 1.0 - g->x);
}
