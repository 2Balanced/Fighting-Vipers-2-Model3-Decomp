/* FUNC 0x48D90 0x54 */
typedef struct {
    char pad[0x48];
    union { int w; struct { unsigned short a, b; } h; } t;   /* 0x48 */
    int d;                                                    /* 0x4C */
    char pad2[0x6A];
    unsigned char flag;                                       /* 0xBA */
    char pad3[0x75];
    float v0, v1, v2;                                         /* 0x130, 0x134, 0x138 */
    char pad4[0x1984];
    float s0, s1, s2;                                         /* 0x1AC0, 0x1AC4, 0x1AC8 */
} G;

register G *g asm("r14");
extern void F_42E38(unsigned short);

void F_48D90(void)
{
    unsigned short b;

    b = g->t.h.b;
    g->d = g->t.w;
    if (b)
        F_42E38(b);
    g->flag = 0;
    g->v0 = g->s0;
    g->v1 = g->s1;
    g->v2 = g->s2;
}
