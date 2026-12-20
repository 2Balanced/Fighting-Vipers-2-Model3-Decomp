/* FUNC 0x51B08 0x94 */
#include "skeleton.h"

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void bone_move_turn(Node *, float);
extern void bone_turn(Node *, float);
extern void mtx_pop(void);

/* Works out the angles of the weapon's two bones at time f of its motion. */
void weapon_animate(Node *s1, Joint *s2, float f)
{
    Joint *v;

    mtx_push();
    v = &s2[33];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    bone_move_turn(s1, f);
    s1 = s1->child[0];
    v = &s2[34];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    bone_turn(s1, f);
    mtx_pop();
}
