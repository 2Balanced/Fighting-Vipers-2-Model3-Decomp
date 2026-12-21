/* FUNC 0x46124 0x40 */
#include "player.h"

register Player *r15 asm("r15");
register Player *r14 asm("r14");
extern Player *player0_ptr;
extern Player *player1_ptr;
extern void apply_attack_hit(void);
extern void armor_take_damage(void);

/* Carries out the hit of player 1 on player 0. */
void hit_player_0(void)
{
    r15 = player0_ptr;
    r14 = player1_ptr;
    if (!(r15->mot_kind2 & 0x400)) {
        apply_attack_hit();
        armor_take_damage();
    }
}
