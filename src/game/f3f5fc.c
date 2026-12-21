/* FUNC 0x3F5FC 0x90 */
#include "pad.h"

extern PadRepeat pad_repeat_1, pad_repeat_2;
extern Pad player_pads;

/* Sets up the buttons that repeat while they are held: the first time after 24 frames, then every 8. */
void pads_init(void)
{
    Pad *p;
    int i;

    for (i = 0; i < 10; i++) {
        pad_repeat_1.wait[i] = 0;
        pad_repeat_1.count[i] = 0;
    }
    for (i = 0; i < 10; i++) {
        pad_repeat_2.wait[i] = 0;
        pad_repeat_2.count[i] = 0;
    }
    pad_repeat_1.delay = 0x18;
    pad_repeat_2.delay = 0x18;
    pad_repeat_1.rate = 8;
    pad_repeat_2.rate = 8;
    p = &player_pads;
    p->repeated = 0;
    p[1].repeated = 0;
}
