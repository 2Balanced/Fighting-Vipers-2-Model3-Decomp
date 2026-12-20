/* FUNC 0x564E0 0x7C */
#include "texture.h"

extern int D_2750B8;
extern TextureQueue D_33BCDC[];
extern int D_580D30, D_580D24;

/* Notes for the debug window which queues still have something in them. */
void texture_note_queues(void)
{
    int i;

    D_2750B8 = 0;
    for (i = 0; i <= 4; i++)
        if (D_33BCDC[i].head != D_33BCDC[i].tail)
            D_2750B8 |= 1 << i;
    if (D_580D30 != D_580D24)
        D_2750B8 |= 0x80000000;
}
