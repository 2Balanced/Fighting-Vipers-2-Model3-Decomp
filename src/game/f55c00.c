/* FUNC 0x55C00 0x15C */
#include "texture.h"

extern int CROM_TEXTURE_SETS[];
extern int CROM_TEXTURES[];
extern TextureJob texture_first_jobs[];
extern int first_queue_read, first_queue_write;
extern void texture_send_list(int *);
extern void texture_queue_clear_first(void);

/* Asks for texture set n in the queue that goes before the others. */
void texture_load_first(int n, int m, int *p, int f)
{
    int *q = &CROM_TEXTURES[CROM_TEXTURE_SETS[n * 2]];
    int b = CROM_TEXTURE_SETS[n * 2 + 1];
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
        e = &texture_first_jobs[first_queue_write];
        e->data = v;
        e->place = x;
        e->size = y;
        e->bank = b;
        e->kind = m;
        first_queue_write++;
        if (first_queue_write > 0xFF)
            first_queue_write = 0;
        if (first_queue_write == first_queue_read) {
            texture_queue_clear_first();
            return;
        }
        v = *q++;
    }
}
