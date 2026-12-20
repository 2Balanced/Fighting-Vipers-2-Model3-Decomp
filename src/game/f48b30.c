/* FUNC 0x48B30 0x58 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern JumpCmd *find_move_command(unsigned short a, unsigned char b);

/* Notes the move that follows during the jump and when it can start. */
void jump_set_next(int a, int b)
{
    JumpCmd *r;

    if ((r = find_move_command(a, 3)) != 0)
        g->land_lead = r->land;
    g->action.w = a;
    g->action_arg = b;
}
