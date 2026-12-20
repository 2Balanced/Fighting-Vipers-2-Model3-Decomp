/* FUNC 0x48E18 0x58 */
/* RODATA 0xA1B08 */
#include "player.h"

register Player *g asm("r14");
extern void start_move_action(void);

/* Start of action 33 (AIRZ_NAGE_TOUCH): the action's own move, only during a jump. */
void start_air_touch_throw(void)
{
    if (g->action.b[0] == 7) {
        start_move_action();
        if (g->command.h[1] != 0) {
            g->mot_coma = 15;
            g->step = 0;
            g->mot_comaf = 15.0f;
        }
    }
}
