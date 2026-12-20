/* FUNC 0x3F5FC 0x90 */
#include "pad.h"

extern PadRepeat D_5809EC, D_580A02;
extern Pad D_3179CC;

/* Sets up the buttons that repeat while they are held: the first time after 24 frames, then every 8. */
void pads_init(void)
{
    Pad *p;
    int i;

    for (i = 0; i < 10; i++) {
        D_5809EC.wait[i] = 0;
        D_5809EC.count[i] = 0;
    }
    for (i = 0; i < 10; i++) {
        D_580A02.wait[i] = 0;
        D_580A02.count[i] = 0;
    }
    D_5809EC.delay = 0x18;
    D_580A02.delay = 0x18;
    D_5809EC.rate = 8;
    D_580A02.rate = 8;
    p = &D_3179CC;
    p->repeated = 0;
    p[1].repeated = 0;
}
