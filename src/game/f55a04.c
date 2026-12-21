/* FUNC 0x55A04 0x20 */
#include "texture.h"

extern TextureQueue texture_queues[];

/* Clears queue i. */
void texture_queue_clear(int i)
{
    texture_queues[i].head = 0;
    texture_queues[i].tail = 0;
}
