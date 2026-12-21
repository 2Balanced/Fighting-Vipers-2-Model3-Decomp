/* FUNC 0x6D4DC 0x18 */
#include "book.h"

extern Settings bookkeep_assignment;

/* The maker's name on the bicycle: on or off. */
void toggle_bike_logo(void)
{
    bookkeep_assignment.bike_logo ^= 1;
}
