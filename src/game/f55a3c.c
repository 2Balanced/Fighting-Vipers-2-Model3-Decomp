/* FUNC 0x55A3C 0x1C4 */
#include "texture.h"

extern int texture_retry_queue, lzss_retry;
extern TextureQueue texture_queues[];
extern int CROM_TEXTURE_SETS[];
extern int CROM_TEXTURES[];
extern void texture_load_first(int, int, int *, int);
extern void texture_send_list(int *, int);
extern void texture_queue_clear(int);

/* Asks for texture set n: into queue f, or with -1 into the one that goes first. */
void texture_load(int n, int m, int *p, int f)
{
    int *q;
    int a, b, c, i, k;
    TextureJob *e;

    if (texture_retry_queue == f)
        lzss_retry = 0;
    if (f == -1) {
        texture_load_first(n, m, p, -1);
        return;
    }
    texture_queues[f].head = 0;
    texture_queues[f].tail = 0;
    q = &CROM_TEXTURES[CROM_TEXTURE_SETS[n * 2]];
    k = CROM_TEXTURE_SETS[n * 2 + 1];
    if (*q == 0x90000000) {
        texture_send_list(q, k);
        return;
    }
    i = texture_queues[f].head;
    while ((a = *q++) != -1) {
        b = *q++;
        c = *q++;
        if (p != 0)
            b = *p++;
        if (f == 1 || f == 4)
            b += 0x400;
        e = &texture_queues[f].jobs[i];
        e->data = a;
        e->place = b;
        e->size = c;
        e->bank = k;
        e->kind = m;
        i++;
        if (i >= 0x80)
            i = 0;
        if (i == texture_queues[f].tail) {
            texture_queue_clear(f);
            break;
        }
    }
    texture_queues[f].head = i;
}
