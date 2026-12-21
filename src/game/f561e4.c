/* FUNC 0x561E4 0xD8 */
#include "ppc.h"

extern int frame_time_us(void);
extern void dma_copy_and_wait(int, unsigned int *, int);
extern void real3d_flush(int);
extern unsigned int texture_buffer[];
extern int lzss_retry;
extern int dma_time;

/* Sends n bytes of unpacked texture. */
void texture_send(int a, int b, unsigned int n)
{
    int t0, d;
    unsigned int *p;

    t0 = frame_time_us();
    p = texture_buffer;
    if (a == 2)
        p += 0x8000;
    STORE_LE32(p, n);
    b |= a;
    STORE_LE32(p + 1, b);
    dma_copy_and_wait(0x94000000, p, ((n >> 1) + 2) >> 2);
    real3d_flush(2);
    lzss_retry = 0;
    d = frame_time_us() - t0;
    if (d > dma_time)
        dma_time = d;
}
