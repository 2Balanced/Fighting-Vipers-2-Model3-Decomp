/* FUNC 0x55A3C 0x1C4 */
/* SYM D_FFDD7000 0xFFDD7000 */
/* SYM D_FFDD7400 0xFFDD7400 */
typedef struct {
    int a, b, c;                   /* 0x0 */
    unsigned char d;               /* 0xC */
    short e;                       /* 0xE */
} Ent;

typedef struct {
    int n;                         /* 0x0 */
    int w4;                        /* 0x4 */
    Ent ent[0x80];                 /* 0x8 */
} Queue;                           /* 0x808 */

extern int D_2750D8, D_2750BC;
extern Queue D_33BCDC[];
extern int D_FFDD7000[];
extern int D_FFDD7400[];
extern void F_55C00(int, int, int *, int);
extern void F_562BC(int *, int);
extern void F_55A04(int);

void F_55A3C(int n, int m, int *p, int f)
{
    int *q;
    int a, b, c, i, k;
    Ent *e;

    if (D_2750D8 == f)
        D_2750BC = 0;
    if (f == -1) {
        F_55C00(n, m, p, -1);
        return;
    }
    D_33BCDC[f].n = 0;
    D_33BCDC[f].w4 = 0;
    q = &D_FFDD7400[D_FFDD7000[n * 2]];
    k = D_FFDD7000[n * 2 + 1];
    if (*q == 0x90000000) {
        F_562BC(q, k);
        return;
    }
    i = D_33BCDC[f].n;
    while ((a = *q++) != -1) {
        b = *q++;
        c = *q++;
        if (p != 0)
            b = *p++;
        if (f == 1 || f == 4)
            b += 0x400;
        e = &D_33BCDC[f].ent[i];
        e->a = a;
        e->b = b;
        e->c = c;
        e->d = k;
        e->e = m;
        i++;
        if (i >= 0x80)
            i = 0;
        if (i == D_33BCDC[f].w4) {
            F_55A04(f);
            break;
        }
    }
    D_33BCDC[f].n = i;
}
