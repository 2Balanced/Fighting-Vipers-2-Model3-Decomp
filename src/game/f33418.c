/* FUNC 0x33418 0x94 */
#include "ppc.h"

extern void dma_copy(int, int *, int);
extern void dma_wait(void);

/* Sends n words to the Real3D, with the bytes turned round on the way; the buffer stays as it
   was. */
void real3d_send(int a, int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
    dma_copy(a, p, n);
    dma_wait();
    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
}
