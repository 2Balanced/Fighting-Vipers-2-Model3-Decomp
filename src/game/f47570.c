/* FUNC 0x47570 0x270 */
/* RODATA 0xA1708 */
typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0x94 - 0x74];
    float x;                       /* 0x94 */
    float y;                       /* 0x98 */
    float z;                       /* 0x9C */
    char padA0[0xC0 - 0xA0];
    int wC0;                       /* 0xC0 */
    char padC4[0xDE4 - 0xC4];
    float fDE4;                    /* 0xDE4 */
    float fDE8;                    /* 0xDE8 */
    float fDEC;                    /* 0xDEC */
    char padDF0[0xE8C - 0xDF0];
    int wE8C;                      /* 0xE8C */
} G;

register G *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern float D_274958, D_27495C, D_5813F8;
extern void F_482DC(float *);
extern void F_477E0(G *);

void F_47570(void)
{
    int s, f, m;
    unsigned int lim, x, z;

    F_482DC(&D_274958);
    s = g->w70 | g2->w70;
    f = g->w6C | g2->w6C;
    if (!(s & 0x100) && (f & 0x3000)) {
        g2->fDE4 = g->fDE4 = g->fDE4 + g2->fDE4;
        g2->fDEC = g->fDEC = g->fDEC + g2->fDEC;
    }
    m = cur->wC0;
    lim = D_5813F8 + 0.2;
    x = (float)__builtin_fabs(g->x);
    z = (float)__builtin_fabs(g->z);
    if (m == 0 || (x < lim && z < lim && (g->wE8C & ~m)))
        F_477E0(g);
    x = (float)__builtin_fabs(g2->x);
    z = (float)__builtin_fabs(g2->z);
    if (m == 0 || (x < lim && z < lim && (g2->wE8C & ~m)))
        F_477E0(g2);
    F_482DC(&D_27495C);
}
