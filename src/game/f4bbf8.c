/* FUNC 0x4BBF8 0x34 */
#include "player.h"

register Player *g asm("r14");

/* Takes a signed char: with an int parameter the extsb lands in r3. */
extern void player_take_damage(signed char);

/* Takes the damage that this way of landing costs. */
void take_landing_damage(void)
{
    signed char v = g->fall_damage;

    if (v)
        player_take_damage(v);
}
