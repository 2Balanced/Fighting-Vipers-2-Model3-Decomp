/* FUNC 0x410BC 0x110 */
/* RODATA 0xA1518 */
#include "player.h"

register Player *g asm("r14");

/* Takes over the action that waits in command_first or command_later, or drops the request if the
   fighter can't act. */
void player_take_request(void)
{
    int a = g->command_first.w;
    int b = g->command.w;
    int c = g->command_later.w;
    unsigned char k;

    if (a != 0) {
        g->command.w = a;
        g->command_later.w = 0;
        return;
    }
    if (c != 0 && g->mot_coma >= g->later_frame) {
        g->command.w = c;
        g->command_later.w = a;
        g->later_frame = 0;
        return;
    }
    k = g->command.b[0];
    switch (k) {
    case 0x17:
        g->command_later.w = b;
        g->command.w = 0;
        g->later_frame = g->answer_frame - 1;
        return;
    case 0x1B:
        g->mot_comaf += 3.0;
        g->command.w = 0;
        g->mot_coma += 3;
        return;
    default:
        if (g->flag & 0x8000000) {
            if (k != 0xB && k != 0x1D) {
                if (g->action.b[0] != 0x29 && g->action.b[0] != 0x2A) {
                    g->command.w = 0;
                    return;
                }
            }
        }
        if (b == 0)
            g->command_later.w = b;
    }
}
