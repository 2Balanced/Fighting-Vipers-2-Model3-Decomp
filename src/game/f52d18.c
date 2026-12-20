/* FUNC 0x52D18 0x28 */
#include "skeleton.h"

/* Tells the four bones of a moving object where their matrices go. */
void object_set_matrices(Object *o)
{
    Node *n = o->nodes;

    n[0].mtx = o->mtx[0];
    n[1].mtx = o->mtx[1];
    n[2].mtx = o->mtx[2];
    n[3].mtx = o->mtx[3];
}
