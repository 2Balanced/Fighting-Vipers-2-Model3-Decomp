/* FUNC 0x4B364 0x5C */
#include "player.h"

register Player *g asm("r14");

extern void player_take_damage(short);
extern void play_char_sound_noted(int);

/* Takes a quarter of the last damage again when the fighter hits the ground, but never the last
   point. */
void player_land_hurt(void)
{
    short n = g->energy;
    short lim = g->taken_damage >> 2;

    if (n > 0) {
        if (n <= lim)
            lim = n - 1;
        player_take_damage(lim);
    }
    if (g->action.b[1] != 2)
        play_char_sound_noted(0);
}
