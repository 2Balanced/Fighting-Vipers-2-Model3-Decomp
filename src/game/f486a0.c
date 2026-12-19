/* FUNC 0x486A0 0x5C */
typedef struct {
    char pad0[0x48];
    unsigned char b48;          /* 0x48 */
    char pad1[0x4C - 0x49];
    unsigned char b4C;          /* 0x4C */
    char pad2[0x6C - 0x4D];
    int f6C;                    /* 0x6C */
    int f70;                    /* 0x70 */
    char pad3[0x603E - 0x74];
    short f603E;                /* 0x603E */
} G;

register G *g asm("r14");
extern void F_4865C(void);

void F_486A0(void)
{
    int c = g->f6C;
    unsigned char a = g->b48;
    unsigned char b = g->b4C;

    if (c >= 0 || !(g->f70 & 0x2000)) {
        if (g->f603E != 0)
            return;
        if (a == b)
            return;
        g->f603E = 0x10;
        F_4865C();
    }
}
