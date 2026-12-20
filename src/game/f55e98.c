/* FUNC 0x55E98 0x140 */
#include "texture.h"

extern int D_2750E4, D_580D20, D_2750BC, D_2750D8;
extern TextureQueue D_33BCDC[];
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
        D_2750E4 = 0;
        D_580D20 = -1;
    } else {
        D_580D20++;
        if (D_580D20 > 4)
            D_580D20 = 0;
        n = D_33BCDC[D_580D20].tail;
        e = &D_33BCDC[D_580D20].jobs[n];
        q = e->data;
        if (n != D_33BCDC[D_580D20].head) {
            D_2750E4 = 0;
            texture_load_piece(e, q);
            if (D_2750BC != 0) {
                D_2750D8 = D_580D20;
                D_580D20--;
            } else {
                D_2750D8 = 0x63;
                n++;
                if (n >= 0x80)
                    n = 0;
                D_33BCDC[D_580D20].tail = n;
            }
        } else {
            texture_queue_clear(D_580D20);
            D_2750E4 = 1;
        }
    }
    texture_note_queues();
}
