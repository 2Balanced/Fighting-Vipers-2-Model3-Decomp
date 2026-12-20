/* FUNC 0x467A8 0x3C */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern Player *D_7511C, *D_75120;

/* How far the fighters are from facing each other. */
void coli_set_dir_diff(void)
{
    short d = (short)(D_7511C->gyang - D_75120->gyang - 0x8000);

    if (d < 0)
        d = -d;
    cur->dir_diff = d;
}
