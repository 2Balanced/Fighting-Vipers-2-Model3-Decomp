/* FUNC 0x4543C 0x11C */
typedef struct {
    char pad0[0xC3C];
    int wC3C[32], wCBC[32], wD3C[32]; /* 0xC3C */
    void *pDBC;                    /* 0xDBC */
    char padDC0[4];
    void *pDC4, *pDC8, *pDCC, *pDD0; /* 0xDC4 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_2034C(void *, int, int);
extern void F_20240(void *, void *, int);

void F_4543C(void)
{
    int *a = g->wD3C, *b = g->wCBC, *c = g->wC3C;
    int *d = g2->wD3C, *e = g2->wCBC, *f = g2->wC3C;
    int i;
    void *t;

    for (i = 0; i < 32; i++, a++, b++, c++, d++, e++, f++) {
        *a = *b | *c;
        *d = *e | *f;
    }
    F_2034C(g->wCBC, 32, 0);
    F_2034C(g2->wCBC, 32, 0);
    F_2034C(g->wC3C, 32, 0);
    F_2034C(g2->wC3C, 32, 0);
    t = g->pDC4;
    g->pDC4 = g->pDC8;
    g->pDC8 = t;
    t = g2->pDC4;
    g2->pDC4 = g2->pDC8;
    g2->pDC8 = t;
    F_20240(g->pDC4, g->pDBC, 0x60);
    F_20240(g2->pDC4, g2->pDBC, 0x60);
    F_20240(g->pDD0, g->pDCC, 0x60);
    F_20240(g2->pDD0, g2->pDCC, 0x60);
}
