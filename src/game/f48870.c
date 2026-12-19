/* FUNC 0x48870 0x2C */
typedef struct {
    char pad[0x4C];
    unsigned char t;   /* 0x4C */
} G;
register G *g asm("r14");

extern void F_4865C(void);

void F_48870(void)
{
    if (g->t != 0x18)
        F_4865C();
}
