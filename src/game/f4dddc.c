/* FUNC 0x4DDDC 0xBC */
#include "player.h"

register Player *p asm("r14");
register Player *q asm("r15");

extern unsigned int debug_switches, main_mode_mask, sub_mode_mask;
extern Player *D_7511C, *D_75120;
extern void player_set_state(void);
extern void player_set_foe_info(void);

/* The task "get_game_info": works out for both fighters where they are and what they could do. */
void get_game_info(void)
{
    if (!(debug_switches & 0x4000000) && !(main_mode_mask & 0xC00000)
        && (!(main_mode_mask & 0x1000000) || !(sub_mode_mask & 0x1000))) {
        if (D_7511C->flag & 1) {
            if (D_75120->flag & 1) {
                p = D_7511C;
                q = D_75120;
                player_set_state();
                p = D_75120;
                q = D_7511C;
                player_set_state();
                p = D_7511C;
                q = D_75120;
                player_set_foe_info();
                p = D_75120;
                q = D_7511C;
                player_set_foe_info();
            }
        }
    }
}
