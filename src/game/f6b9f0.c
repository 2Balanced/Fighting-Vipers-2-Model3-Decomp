/* FUNC 0x6B9F0 0x58 */
#include "player.h"

register Player *g asm("r14");

extern void turn_wheel(unsigned short *, int);

/* The wheels turn forward or back, by tire_flag. */
void player_turn_wheels(void)
{
    PartModel *s = &g->worn;

    turn_wheel(&s[3].held_yang, g->tire_flag & 0xF);
    turn_wheel(&s[4].held_yang, (g->tire_flag >> 5) & 0xF);
}
