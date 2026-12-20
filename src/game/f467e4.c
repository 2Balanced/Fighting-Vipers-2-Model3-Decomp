/* FUNC 0x467E4 0x248 */
/* RODATA 0xA16B0 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC0 - 4];
    int wC0;                       /* 0xC0 */
} Cur;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x94 - 4];
    float f94;                     /* 0x94 */
    char pad98[4];
    float f9C;                     /* 0x9C */
    char padA0[0xE8C - 0xA0];
    int wE8C;                      /* 0xE8C */
} G;

register Cur *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern float D_5813F8;
extern void mtx_push(void), mtx_pop(void);
extern void F_46A60(G *), F_46F84(G *, G *);

void F_467E4(void)
{
    unsigned int r;

    if (cur->w0 & 4)
        return;
    r = D_5813F8 + 0.2;
    mtx_push();
    F_46A60(g);
    if (cur->wC0 == 0) {
        F_46F84(g, g2);
    } else {
        unsigned int x = (float)__builtin_fabs(g->f94);
        unsigned int z = (float)__builtin_fabs(g->f9C);

        if ((g->w0 & 0x4000000) && x < r && z < r)
            cur->wC0 |= g->wE8C;
    }
    F_46A60(g2);
    if (cur->wC0 == 0) {
        F_46F84(g2, g);
    } else {
        unsigned int x = (float)__builtin_fabs(g2->f94);
        unsigned int z = (float)__builtin_fabs(g2->f9C);

        if ((g2->w0 & 0x4000000) && x < r && z < r)
            cur->wC0 |= g2->wE8C;
    }
    mtx_pop();
}
