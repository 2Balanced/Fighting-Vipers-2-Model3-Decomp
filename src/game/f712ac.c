/* FUNC 0x712AC 0x54 */
#include "player.h"

extern unsigned char who_plays;
extern Player *player0_ptr, *player1_ptr;

/* The computer's fighter gets the other costume if both sides have the same fighter. */
void foe_choose_costume(void)
{
    Player *p, *q;

    p = player0_ptr;
    q = player1_ptr;
    if (who_plays == 2) {
        p = q;
        q = player0_ptr;
    }
    q->color = 0;
    if ((*(int *)&p->chara & 0xFFFF0000) == (*(int *)&q->chara & 0xFFFF0000))
        q->color = 1;
}
