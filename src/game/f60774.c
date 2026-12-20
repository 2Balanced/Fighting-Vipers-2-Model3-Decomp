/* FUNC 0x60774 0x24 */
#include "task.h"

register Entry *cur asm("r12");

extern int D_581408;
extern int D_279688[];

/* Notes when the player has decided. */
void entry_note_time(void)
{
    D_279688[cur->no] = D_581408;
}
