/* FUNC 0x41A54 0x10C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern int cry_sounds[][16], cry_sounds_asia[][16], voice_offset_2p[];
extern unsigned char country;
extern int main_mode_mask;
extern void sound_play_game(int);

/* Event 9: plays a voice of the fighter. */
void event_voice(short a, short b, Event **pp)
{
    Event *p = *pp;
    int n;

    if (a == b && !(main_mode_mask & 0xC0000)) {
        if (p->n == 0x15) {
            n = 0xBD5000;
            if (g->no == 0)
                n = 0xBC5000;
            sound_play_game(n);
        } else {
            if (country == 3)
                n = cry_sounds_asia[p->n][g->chara];
            else
                n = cry_sounds[p->n][g->chara];
            if (n != 0) {
                if (g->no != 0)
                    n += voice_offset_2p[g->chara];
                sound_play_game(n);
            }
        }
    }
    p++;
    *pp = p;
}
