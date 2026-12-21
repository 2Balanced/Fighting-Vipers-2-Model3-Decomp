/* FUNC 0x564E0 0x7C */
#include "texture.h"

extern int tex_send_flag;
extern TextureQueue texture_queues[];
extern int first_queue_write, first_queue_read;

/* Notes for the debug window which queues still have something in them. */
void texture_note_queues(void)
{
    int i;

    tex_send_flag = 0;
    for (i = 0; i <= 4; i++)
        if (texture_queues[i].head != texture_queues[i].tail)
            tex_send_flag |= 1 << i;
    if (first_queue_write != first_queue_read)
        tex_send_flag |= 0x80000000;
}
