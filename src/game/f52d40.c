/* FUNC 0x52D40 0x38 */
/* DATA 0x274DAC */
#include "player.h"

extern Player *D_274D94[];

int D_274DAC[] = {0x317E74, 0x32025C};

/* Tells both fighters where the keys of their motion are unpacked to. */
void keys_set_fighters(void)
{
    int i;

    for (i = 0; i < 2; i++) {
        Player *o = D_274D94[i];
        o->keys = D_274DAC[i];
        o->keys_used = 0;
    }
}
