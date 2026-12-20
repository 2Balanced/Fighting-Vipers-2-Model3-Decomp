/* FUNC 0x48D54 0x3C */
#include "player.h"

register Player *g asm("r14");
extern int find_follow_up(int);

/* Start of action 25 (SHIFT): goes on with one of the moves that can follow. */
void start_follow_up(void)
{
    unsigned char v = g->command.b[3];

    if (find_follow_up(v))
        g->follow_kind = v;
}
