/* FUNC 0x3F6F4 0x80 */
#include "pad.h"

extern Pad player_pads[];
extern char pad_repeat_1[], pad_repeat_2[];
extern void pad_repeat(char *, int *, int, int);

/* Adds the repeats of held buttons for both players. */
void pads_step(void)
{
    player_pads[0].repeated = 0;
    player_pads[1].repeated = 0;
    pad_repeat(pad_repeat_1, &player_pads[0].repeated, player_pads[0].pressed, player_pads[0].held);
    pad_repeat(pad_repeat_2, &player_pads[1].repeated, player_pads[1].pressed, player_pads[1].held);
}
