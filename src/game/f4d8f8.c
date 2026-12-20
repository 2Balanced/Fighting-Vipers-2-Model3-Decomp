/* FUNC 0x4D8F8 0x60 */
#include "player.h"

register Player *g asm("r14");

/* Action 43 (GUARD_SHIFT): wards off a blow. Once it has caught one (apply_attack_hit notes that in
   the action word), the move in command_then follows. */
void act_guard_shift(void)
{
    int v;

    if (g->mot_coma < g->motd_follow2) {
        v = g->action.w;
        if (v & 0x10000) {
            v = g->command_then;
            if (v != 0) {
                g->command.w = v;
                g->command_then = 0;
            }
        }
    } else {
        g->command_then = 0;
        g->action.w = 0;
        g->script = 0;
        g->script_time = 0;
        g->flag &= ~0x08000000;
    }
}
