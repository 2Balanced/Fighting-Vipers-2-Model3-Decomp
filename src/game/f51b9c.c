/* FUNC 0x51B9C 0x110 */
#include "skeleton.h"

extern short D_580DD8, D_580DF4;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_store(float *);
extern void mtx_translate(float, float, float);
extern void bone_move_turn(Node *, float);
extern void mtx_turn_y(short), mtx_turn_z(short);

/* Works out the angles of a helicopter's four bones (c_heri, y_roter, z_roter, c_serch): the two rotors
   turn with D_580DF4 and D_580DD8, the others move by the curves of the motion. */
void object_animate(Node *n, Joint *j, float t)
{
    Joint *q;

    mtx_push();
    bone_move_turn(n, t);
    mtx_store(n->mtx);
    mtx_push();
    q = &j[1];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_y(n->yang = D_580DF4);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    mtx_push();
    q = &j[2];
    n = n->child[1];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang = D_580DD8);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    mtx_push();
    q = &j[3];
    n = n->child[2];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_move_turn(n, t);
    mtx_store(n->mtx);
    mtx_pop();
    mtx_pop();
}
