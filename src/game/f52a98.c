/* FUNC 0x52A98 0x70 */
#include "skeleton.h"

/* Notes in this bone and in all below it which bone each of them hangs on. */
void skeleton_set_parents(Node *node, Node *parent)
{
    int i;

    node->parent = parent;
    for (i = 0; i < node->count; i++)
        skeleton_set_parents(node->child[i], node);
}
