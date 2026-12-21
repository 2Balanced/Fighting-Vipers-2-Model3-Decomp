/* FUNC 0x4DDDC 0xBC */
#include "player.h"

register Player *p asm("r14");
register Player *q asm("r15");

extern unsigned int debug_switches, main_mode_mask, sub_mode_mask;
extern Player *player0_ptr, *player1_ptr;
extern void player_set_state(void);
extern void player_set_foe_info(void);

/* The task "get_game_info": works out for both fighters where they are and what they could do. */
void get_game_info(void)
{
    if (!(debug_switches & 0x4000000) && !(main_mode_mask & 0xC00000)
        && (!(main_mode_mask & 0x1000000) || !(sub_mode_mask & 0x1000))) {
        if (player0_ptr->flag & 1) {
            if (player1_ptr->flag & 1) {
                p = player0_ptr;
                q = player1_ptr;
                player_set_state();
                p = player1_ptr;
                q = player0_ptr;
                player_set_state();
                p = player0_ptr;
                q = player1_ptr;
                player_set_foe_info();
                p = player1_ptr;
                q = player0_ptr;
                player_set_foe_info();
            }
        }
    }
}
