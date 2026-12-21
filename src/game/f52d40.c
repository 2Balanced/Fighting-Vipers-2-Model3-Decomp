/* FUNC 0x52D40 0x38 */
/* DATA 0x274DAC */
#include "player.h"

extern Player *player_works[];

int player_key_places[] = {0x317E74, 0x32025C};

/* Tells both fighters where the keys of their motion are unpacked to. */
void keys_set_fighters(void)
{
    int i;

    for (i = 0; i < 2; i++) {
        Player *o = player_works[i];
        o->keys = player_key_places[i];
        o->keys_used = 0;
    }
}
