/* FUNC 0x55C00 0x15C */
/* SYM D_FFDD7000 0xFFDD7000 */
/* SYM D_FFDD7400 0xFFDD7400 */
typedef struct {
    int w0;                        /* 0x0 */
    int w4;                        /* 0x4 */
    int w8;                        /* 0x8 */
    unsigned char bC;              /* 0xC */
    char padD;
    short sE;                      /* 0xE */
} Ent;                             /* 0x10 */

extern int D_FFDD7000[];
extern int D_FFDD7400[];
extern Ent D_33ACDC[];
extern int D_580D24, D_580D30;
extern void F_562BC(int *);
extern void F_55A24(void);

void F_55C00(int n, int m, int *p, int f)
{
    int *q = &D_FFDD7400[D_FFDD7000[n * 2]];
    int b = D_FFDD7000[n * 2 + 1];
    int v = *q;
    int x, y;
    Ent *e;

    if (v == 0x90000000) {
        F_562BC(q);
        return;
    }
    q++;
    while (v != -1) {
        x = *q++;
        y = *q++;
        if (p != 0)
            x = *p++;
        if (f == 1 || f == 4)
            x += 0x400;
        e = &D_33ACDC[D_580D30];
        e->w0 = v;
        e->w4 = x;
        e->w8 = y;
        e->bC = b;
        e->sE = m;
        D_580D30++;
        if (D_580D30 > 0xFF)
            D_580D30 = 0;
        if (D_580D30 == D_580D24) {
            F_55A24();
            return;
        }
        v = *q++;
    }
}
