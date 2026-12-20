/* FUNC 0x437A8 0x14 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 8: the end; the events follow. */
int move_events(MoveCmd *c)
{
    Event *p = (Event *)(c + 1);

    g->next_event = p;
    g->events = p;
    return 0;
}
