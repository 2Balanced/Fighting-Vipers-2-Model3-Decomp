/* FUNC 0x41E28 0xA4 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 17: a hand takes another shape. */
void event_hand(int a, int b, HandEvent **pp)
{
    HandEvent *src = *pp;
    HandPose *dst;
    int flags;
    int v;

    if (src->hand == 1)
        dst = &g->hands[0];
    else
        dst = &g->hands[1];

    flags = dst->flag;
    if (g->armor_flag & 4)
        flags &= 0xEFFFFFFF;
    else
        flags |= 0x10000000;

    if (g->chara == 0 && src->shape == 7)
        flags |= 0x08000000;
    else
        flags &= 0xF7FFFFFF;

    flags |= 0x80000000;
    dst->flag = flags;

    dst->from = src->head.at;
    dst->frames = src->frames;
    dst->shape2 = src->shape;
    v = src->shape;
    src++;
    dst->b8 = 0;
    dst->b9 = 0;
    dst->time = 0;
    dst->shape = v;
    *pp = src;
}
