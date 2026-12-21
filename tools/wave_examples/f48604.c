/* FUNC 0x48604 0x58 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
extern const Action actions[];

/* Starts the action that command asks for. */
void player_start_action(void)
{
    if (g->command.b[0] < 0x34) {
        if (g->command.w != 0)
            actions[g->command.b[0]].start();
        g->command.w = 0;
    }
}
