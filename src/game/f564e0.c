/* FUNC 0x564E0 0x7C */
#include "texture.h"

extern int D_2750B8;
extern TextureQueue texture_queues[];
extern int first_queue_write, first_queue_read;

/* Notes for the debug window which queues still have something in them. */
void texture_note_queues(void)
{
    int i;

    D_2750B8 = 0;
    for (i = 0; i <= 4; i++)
        if (texture_queues[i].head != texture_queues[i].tail)
            D_2750B8 |= 1 << i;
    if (first_queue_write != first_queue_read)
        D_2750B8 |= 0x80000000;
}
