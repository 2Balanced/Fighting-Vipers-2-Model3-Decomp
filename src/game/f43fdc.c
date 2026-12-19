/* FUNC 0x43FDC 0xC4 */
typedef struct {
    char pad0[0xB8];
    int f_b8;                          /* 0xB8 */
    char pad1[0xF44 - 0xBC];
    int f_f44;                         /* 0xF44 */
    char pad2[0x60A8 - 0xF48];
    int a[24];                         /* 0x60A8 */
    char pad3[0x6118 - 0x6108];
    int b[24];                         /* 0x6118 */
} Globals;

register Globals *g asm("r14");

extern void F_44274(int *);
extern void F_444B4(int *);

void F_43FDC(int **p)
{
    int idx = g->f_f44;
    int i;
    int *s, *d;

    idx = (idx >> 2) & 3;
    s = p[idx];
    d = g->a;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    s = p[idx + 4];
    d = g->b;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    if ((g->f_b8 & 0xFFFF0000) == 0x0E010000 && (g->f_f44 & 4) == 0)
        g->b[3] = 0x14AA;

    F_44274(p);
    F_444B4(p);
}
