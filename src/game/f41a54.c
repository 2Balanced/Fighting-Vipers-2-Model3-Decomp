/* FUNC 0x41A54 0x10C */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern int D_ED480[][16], D_ED9C0[][16], D_120D60[];
extern unsigned char D_120557;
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
            if (D_120557 == 3)
                n = D_ED9C0[p->n][g->chara];
            else
                n = D_ED480[p->n][g->chara];
            if (n != 0) {
                if (g->no != 0)
                    n += D_120D60[g->chara];
                sound_play_game(n);
            }
        }
    }
    p++;
    *pp = p;
}
