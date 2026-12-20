/* FUNC 0x6D4DC 0x18 */
#include "book.h"

extern Settings D_120520;

/* The maker's name on the bicycle: on or off. */
void toggle_bike_logo(void)
{
    D_120520.bike_logo ^= 1;
}
