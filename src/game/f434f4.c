/* FUNC 0x434F4 0x14 */
#include "player.h"

register Player *g asm("r14");

/* Command 0: the end, without events. */
int move_stop(void)
{
    g->next_event = 0;
    g->events = 0;
    return 0;
}
