/* FUNC 0x50D5C 0x28 */
#include "player.h"

extern int point_shown_no;
extern Player *player0_ptr;
extern HitPlace *point_shown;

register Player *g asm("r14");

/* Sets which of the 32 places of player 0's body a debug window shows. Nothing calls it. */
void set_point_shown(void)
{
    g = player0_ptr;
    point_shown = &g->places[point_shown_no];
}
