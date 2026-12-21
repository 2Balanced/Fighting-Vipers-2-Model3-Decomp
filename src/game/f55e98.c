/* FUNC 0x55E98 0x140 */
#include "texture.h"

extern int tex_trans, texture_queue_no, lzss_retry, texture_retry_queue;
extern TextureQueue texture_queues[];
extern int texture_loader_step_first(void);
extern void texture_load_piece(TextureJob *, int *);
extern void texture_queue_clear(int);
extern void texture_note_queues(void);

/* Loads one piece: from the first queue, else from the next of the other five. */
void texture_loader_step(void)
{
    TextureJob *e;
    int *q;
    int n;

    if (texture_loader_step_first() == 1) {
        tex_trans = 0;
        texture_queue_no = -1;
    } else {
        texture_queue_no++;
        if (texture_queue_no > 4)
            texture_queue_no = 0;
        n = texture_queues[texture_queue_no].tail;
        e = &texture_queues[texture_queue_no].jobs[n];
        q = e->data;
        if (n != texture_queues[texture_queue_no].head) {
            tex_trans = 0;
            texture_load_piece(e, q);
            if (lzss_retry != 0) {
                texture_retry_queue = texture_queue_no;
                texture_queue_no--;
            } else {
                texture_retry_queue = 0x63;
                n++;
                if (n >= 0x80)
                    n = 0;
                texture_queues[texture_queue_no].tail = n;
            }
        } else {
            texture_queue_clear(texture_queue_no);
            tex_trans = 1;
        }
    }
    texture_note_queues();
}
