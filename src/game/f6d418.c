/* FUNC 0x6D418 0x18 */
#include "book.h"

extern Settings bookkeep_assignment;

/* The option at 0x32, which is on no page. Nothing calls it. */
void toggle_option_32(void)
{
    bookkeep_assignment.b32 ^= 1;
}
