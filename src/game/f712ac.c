/* FUNC 0x712AC 0x54 */
#include "player.h"

extern unsigned char D_58145A;
extern Player *D_7511C, *D_75120;

/* The computer's fighter gets the other costume if both sides have the same fighter. */
void foe_choose_costume(void)
{
    Player *p, *q;

    p = D_7511C;
    q = D_75120;
    if (D_58145A == 2) {
        p = q;
        q = D_7511C;
    }
    q->color = 0;
    if ((*(int *)&p->chara & 0xFFFF0000) == (*(int *)&q->chara & 0xFFFF0000))
        q->color = 1;
}
