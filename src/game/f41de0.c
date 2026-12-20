/* FUNC 0x41DE0 0x48 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 16: changes the face. */
void event_face(int a, int b, Event **p)
{
    Event *q = *p;

    g->eyes = q->n;
    if ((signed char)g->eyes > 4)
        g->eyes = 0;
    if ((signed char)g->eyes != 0) {
        g->blink_time = 0;
        g->blink_flag = 0;
    }
    q++;
    *p = q;
}
