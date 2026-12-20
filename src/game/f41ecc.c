/* FUNC 0x41ECC 0x38 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 18: how long the fighter has to lie on the ground when the attack has missed; after one at
   somebody who lies (attack point 4) in any case. */
void event_down_time(int a, int b, ShortEvent **c)
{
    ShortEvent *p = *c;
    unsigned short v = p->a;

    if (g->attk_point == 4 || !(g->atk_res & 2)) {
        g->down_counter = v;
        g->down_extra = 0;
    }
    p++;
    *c = p;
}
