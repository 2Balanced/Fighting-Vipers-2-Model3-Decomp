/* FUNC 0x4CE54 0x78 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern MoveCmd *find_move_command(int, int);
extern void end_touch_throw(void);

/* If the attack has hit, asks for the throw that command 22 of the move names; otherwise the attack
   ends like any other. The base is a variable of its own: in one expression the compiler
   reassociates the sum and adds the constant last (0xC004000 + p->n + (b << 16) gives the same
   code). */
void try_touch_throw(void)
{
    MoveCmd *p;

    if ((g->mot_kind & 0x40800000) == 0x800000 && (g->atk_res & 2) &&
        (p = find_move_command(g->action.h[1], 0x16)) != 0) {
        int base = (g->action.b[1] << 16) + 0xC004000;

        g->command.w = p->n + base;
    } else
        end_touch_throw();
}
