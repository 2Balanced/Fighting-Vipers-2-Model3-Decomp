/* FUNC 0x4894C 0x54 */
typedef struct {
    char pad[0x48];
    union { unsigned char b; int w; } a;   /* 0x48 */
    union { unsigned char b; int w; } c;   /* 0x4C */
    char pad2[0x6A];
    unsigned char flag;                    /* 0xBA */
} G;
register G *g asm("r14");
extern void F_4865C(void);

void F_4894C(void)
{
    int a, c;

    a = g->a.w;
    c = g->c.w;
    if (g->a.b == g->c.b && (c & 0x400000) && g->flag == 3)
        g->c.w = a;
    else
        F_4865C();
}
