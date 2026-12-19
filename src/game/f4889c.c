/* FUNC 0x4889C 0x48 */
typedef struct {
    char pad[0x6C];
    int f6C;      /* 0x6C */
    int f70;      /* 0x70 */
} G;

register G *g asm("r14");

extern void F_4865C(void);

void F_4889C(void)
{
    int a = g->f70;
    int b = g->f6C;

    if (!(a & 0x10000) || (b & 0x20000000)) {
        if (b >= 0 && !(a & 0x2000))
            F_4865C();
    }
}
