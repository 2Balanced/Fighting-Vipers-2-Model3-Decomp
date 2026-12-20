/* FUNC 0x55A3C 0x1C4 */
/* SYM D_FFDD7000 0xFFDD7000 */
/* SYM D_FFDD7400 0xFFDD7400 */
#include "texture.h"

extern int D_2750D8, D_2750BC;
extern TextureQueue D_33BCDC[];
extern int D_FFDD7000[];
extern int D_FFDD7400[];
extern void texture_load_first(int, int, int *, int);
extern void texture_send_list(int *, int);
extern void texture_queue_clear(int);

/* Asks for texture set n: into queue f, or with -1 into the one that goes first. */
void texture_load(int n, int m, int *p, int f)
{
    int *q;
    int a, b, c, i, k;
    TextureJob *e;

    if (D_2750D8 == f)
        D_2750BC = 0;
    if (f == -1) {
        texture_load_first(n, m, p, -1);
        return;
    }
    D_33BCDC[f].head = 0;
    D_33BCDC[f].tail = 0;
    q = &D_FFDD7400[D_FFDD7000[n * 2]];
    k = D_FFDD7000[n * 2 + 1];
    if (*q == 0x90000000) {
        texture_send_list(q, k);
        return;
    }
    i = D_33BCDC[f].head;
    while ((a = *q++) != -1) {
        b = *q++;
        c = *q++;
        if (p != 0)
            b = *p++;
        if (f == 1 || f == 4)
            b += 0x400;
        e = &D_33BCDC[f].jobs[i];
        e->data = a;
        e->place = b;
        e->size = c;
        e->bank = k;
        e->kind = m;
        i++;
        if (i >= 0x80)
            i = 0;
        if (i == D_33BCDC[f].tail) {
            texture_queue_clear(f);
            break;
        }
    }
    D_33BCDC[f].head = i;
}
