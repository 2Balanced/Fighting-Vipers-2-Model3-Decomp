/* FUNC 0x606D0 0x80 */
/* RODATA 0xB1720 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
extern Player *D_7511C, *D_75120;

/* The player is done when the fighter chosen stands on the ground. */
void entry_check_done(void)
{
    Entry *o = cur;
    Player *tbl[4];
    Player *sel;
    int flags;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    sel = tbl[o->no];
    if (!(sel->flag & 1))
        return;
    flags = o->flag;
    if (!(flags & 0x20))
        return;
    if (sel->pos.y <= sel->ypos_adjust + 0.0)
        o->flag = flags | 8;
}
