/* FUNC 0x562BC 0x80 */
#include "ppc.h"

extern void wait_frame_part(void);
extern void dma_copy_and_wait(int, unsigned int *, int);
extern void real3d_flush(int);
extern unsigned int dma_buffer[];

/* Sends a list of words, ended by -1, to the address in front of it. The words go to dma_buffer
   in the other byte order first, dma_copy_and_wait sends them. */
void texture_send_list(int *p)
{
    int n, i, v;
    unsigned int *q;

    wait_frame_part();
    n = *p++;
    q = dma_buffer;
    for (i = 0; (v = *p++) != -1; i++)
        STORE_LE32(q++, v);
    dma_copy_and_wait(n, dma_buffer, i);
    real3d_flush(2);
}
