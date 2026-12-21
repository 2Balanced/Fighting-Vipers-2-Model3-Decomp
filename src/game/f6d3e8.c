/* FUNC 0x6D3E8 0x18 */
#include "book.h"

extern Settings bookkeep_assignment;

/* SURVIVAL MODE: on or off. */
void toggle_survival_mode(void)
{
    bookkeep_assignment.survival ^= 1;
}
