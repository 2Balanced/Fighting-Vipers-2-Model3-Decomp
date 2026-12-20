/* FUNC 0x6D3E8 0x18 */
#include "book.h"

extern Settings D_120520;

/* SURVIVAL MODE: on or off. */
void toggle_survival_mode(void)
{
    D_120520.survival ^= 1;
}
