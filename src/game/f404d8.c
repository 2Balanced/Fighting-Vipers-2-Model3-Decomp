/* FUNC 0x404D8 0x50 */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");
extern void player_save_last_frame(void);

/* Keeps the values of this frame for both fighters. */
void players_save_last_frame(void)
{
    Player *t;

    t = g;
    player_save_last_frame();
    g = h;
    h = t;
    player_save_last_frame();
    h = g;
    g = t;
}
