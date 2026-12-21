/* FUNC 0x60D34 0x84 */
/* RODATA 0xB1750 */
#include "task.h"

extern BytePair entry_cursors, entry_last_cursors, entry_costumes, entry_last_costumes, entry_kept_cursors;
extern float entry_start_x[2];

/* The cursors at the ends of the row, the first costumes. */
void entry_reset(void)
{
    entry_kept_cursors.p1 = 0;
    entry_last_cursors.p1 = 0;
    entry_cursors.p1 = 0;
    entry_kept_cursors.p2 = 10;
    entry_last_cursors.p2 = 10;
    entry_cursors.p2 = 10;
    entry_last_costumes.p2 = 0;
    entry_costumes.p2 = 0;
    entry_last_costumes.p1 = 0;
    entry_costumes.p1 = 0;
    entry_start_x[0] = -4.0f;
    entry_start_x[1] = 4.0f;
}
