/* FUNC 0x55A04 0x20 */
#include "texture.h"

extern TextureQueue D_33BCDC[];

/* Clears queue i. */
void texture_queue_clear(int i)
{
    D_33BCDC[i].head = 0;
    D_33BCDC[i].tail = 0;
}
