/* FUNC 0x6D418 0x18 */
#include "book.h"

extern Settings D_120520;

/* The option at 0x32, which is on no page. Nothing calls it. */
void toggle_option_32(void)
{
    D_120520.b32 ^= 1;
}
