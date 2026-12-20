/* FUNC 0x6B638 0x9C */
typedef struct {
    short a;                        /* 0x0 */
    short b;                        /* 0x2 */
    short c;                        /* 0x4 */
    short d;                        /* 0x6 */
    char pad8[0x2C - 0x8];
} Rec;

typedef struct {
    short b, c, d;
} Sub;

typedef struct {
    char pad0[0x5E44];
    Rec a5E44;                      /* 0x5E44 */
    char pad1[0x5FAC - 0x5E44 - sizeof(Rec)];
    int w5FAC;                      /* 0x5FAC */
} Globals;

register Globals *g asm("r14");

extern void mtx_push(void);
extern void F_6B6D4(Rec *, Rec *);
extern void mtx_pop(void);

void F_6B638(void)
{
    Rec *p, *first;
    short v;

    first = p = &g->a5E44;
    if (p == (Rec *)-1)
        return;
    mtx_push();
    for (;;) {
        if (g->w5FAC & 1) {
            if (g->w5FAC & 0x20)
                v = p->d;
            else
                v = p->c;
        } else
            v = p->b;
        if (v < 0)
            break;
        F_6B6D4(first, p);
        p++;
    }
    mtx_pop();
}
