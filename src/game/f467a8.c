/* FUNC 0x467A8 0x3C */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern Player *player0_ptr, *player1_ptr;

/* How far the fighters are from facing each other. */
void coli_set_dir_diff(void)
{
    short d = (short)(player0_ptr->gyang - player1_ptr->gyang - 0x8000);

    if (d < 0)
        d = -d;
    cur->dir_diff = d;
}
