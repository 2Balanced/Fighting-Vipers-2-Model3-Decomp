/* FUNC 0x55C00 0x15C */
/* SYM D_FFDD7000 0xFFDD7000 */
/* SYM D_FFDD7400 0xFFDD7400 */
#include "texture.h"

extern int D_FFDD7000[];
extern int D_FFDD7400[];
extern TextureJob D_33ACDC[];
extern int D_580D24, D_580D30;
extern void texture_send_list(int *);
extern void texture_queue_clear_first(void);

/* Asks for texture set n in the queue that goes before the others. */
void texture_load_first(int n, int m, int *p, int f)
{
    int *q = &D_FFDD7400[D_FFDD7000[n * 2]];
    int b = D_FFDD7000[n * 2 + 1];
    int v = *q;
    int x, y;
    TextureJob *e;

    if (v == 0x90000000) {
        texture_send_list(q);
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
        e->data = v;
        e->place = x;
        e->size = y;
        e->bank = b;
        e->kind = m;
        D_580D30++;
        if (D_580D30 > 0xFF)
            D_580D30 = 0;
        if (D_580D30 == D_580D24) {
            texture_queue_clear_first();
            return;
        }
        v = *q++;
    }
}
