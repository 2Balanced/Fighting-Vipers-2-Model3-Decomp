/* FUNC 0x53D58 0xA4 */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern void mtx_push(void);
extern void bone_move_turn(Node *, float);
extern void mtx_pop(void);

/* Where the body is at time v of the motion, seen from the fighter's place. */
void motion_get_origin(Node *o, int mode, float v)
{
    register float a asm("61"), b asm("62"), c asm("63");

    mtx_push();
    bone_move_turn(o, v);
    o = o->child[0];
    mtx_push();
    bone_move_turn(o, v);
    if (g->flag & 0x2000000)
        g->mot_origin.x = -a;
    else
        g->mot_origin.x = a;
    g->mot_origin.y = b;
    g->mot_origin.z = c;
    mtx_pop();
    mtx_pop();
}
