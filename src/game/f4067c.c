/* FUNC 0x4067C 0x6C */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void player_take_request(void);
extern void players_match_throws(void);

/* Both fighters take up the commands that wait for them; then the throws between them are settled.
   The globals are set again after the last call (a call may change them): those two copies are what
   the bytes have. */
void players_decide(void)
{
    Player *a = g;
    Player *b = h;

    player_take_request();
    g = b;
    player_take_request();
    g = a;
    players_match_throws();
    g = a;
    g->command_first.w = 0;
    h = b;
    h->command_first.w = 0;
}
