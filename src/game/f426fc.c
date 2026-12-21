/* FUNC 0x426FC 0x11C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern int cry_sounds[][16], cry_sounds_asia[][16], voice_offset_2p[];
extern unsigned char country;
extern int main_mode_mask;
extern void sound_play_game(int);

/* Event 53: plays a voice if the attack had a certain result. */
void event_voice_if(short a, short b, ResultEvent **pp)
{
    ResultEvent *p = *pp;
    int n;

    if (g->atk_res & p->result) {
        if (a == b && !(main_mode_mask & 0xC0000)) {
            if (p->head.n == 0x15) {
                n = 0xBD5000;
                if (g->no == 0)
                    n = 0xBC5000;
                sound_play_game(n);
            } else {
                if (country == 3)
                    n = cry_sounds_asia[p->head.n][g->chara];
                else
                    n = cry_sounds[p->head.n][g->chara];
                if (n != 0) {
                    if (g->no != 0)
                        n += voice_offset_2p[g->chara];
                    sound_play_game(n);
                }
            }
        }
    }
    p++;
    *pp = p;
}
