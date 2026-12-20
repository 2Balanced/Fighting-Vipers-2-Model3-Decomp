/* FUNC 0x52948 0xC8 */
#include "skeleton.h"

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_z(unsigned short);
extern void mtx_turn_y(unsigned short);
extern void mtx_turn_x(unsigned short);
extern void mtx_store(int);
extern void mtx_pop(void);

/* Makes the matrices of the two bones of a weapon. */
void weapon_matrices(Node *node, Joint *s2)
{
    Joint *v;

    mtx_push();
    v = &s2[33];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    mtx_translate(node->pos.x, node->pos.y, node->pos.z);
    mtx_turn_z(node->zang);
    mtx_turn_y(node->yang);
    mtx_turn_x(node->xang);
    mtx_store((int)node->mtx);
    v = &s2[34];
    node = node->child[0];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    mtx_turn_z(node->zang);
    mtx_turn_y(node->yang);
    mtx_turn_x(node->xang);
    mtx_store((int)node->mtx);
    mtx_pop();
}
