/* FUNC 0x60774 0x24 */
#include "task.h"

register Entry *cur asm("r12");

extern int entry_timer;
extern int entry_decide_times[];

/* Notes when the player has decided. */
void entry_note_time(void)
{
    entry_decide_times[cur->no] = entry_timer;
}
