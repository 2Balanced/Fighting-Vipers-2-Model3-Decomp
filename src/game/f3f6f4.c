/* FUNC 0x3F6F4 0x80 */
#include "pad.h"

extern Pad D_3179CC[];
extern char D_5809EC[], D_580A02[];
extern void pad_repeat(char *, int *, int, int);

/* Adds the repeats of held buttons for both players. */
void pads_step(void)
{
    D_3179CC[0].repeated = 0;
    D_3179CC[1].repeated = 0;
    pad_repeat(D_5809EC, &D_3179CC[0].repeated, D_3179CC[0].pressed, D_3179CC[0].held);
    pad_repeat(D_580A02, &D_3179CC[1].repeated, D_3179CC[1].pressed, D_3179CC[1].held);
}
