/* FUNC 0x460E4 0x40 */
#include "player.h"

register Player *r15 asm("r15");
register Player *r14 asm("r14");

extern Player *player1_ptr;
extern Player *player0_ptr;
extern void apply_attack_hit(void);
extern void armor_take_damage(void);

/* Carries out the hit of player 0 on player 1. */
void hit_player_1(void)
{
    r15 = player1_ptr;
    r14 = player0_ptr;
    if (!(r15->mot_kind2 & 0x400)) {
        apply_attack_hit();
        armor_take_damage();
    }
}
