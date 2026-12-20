/* FUNC 0x42060 0x24 */
/* RODATA 0xA1544 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 24: no speed over the floor any more. */
void event_stop(int a, int b, Event **c)
{
    Event *p = *c + 1;

    g->spd.x = 0.0f;
    g->spd.z = 0.0f;
    *c = p;
}
