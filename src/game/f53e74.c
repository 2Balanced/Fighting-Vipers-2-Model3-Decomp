/* FUNC 0x53E74 0x120 */
#include "skeleton.h"

/* Builds n bones from their description; base is the number of the first. */
void skeleton_build(int base, int n, Node *nodes, Joint *src)
{
    Node *p = nodes;
    int i, j, zero = 0;

    for (i = 0; i < n; i++, p++, src++) {
        p->name = (int)src->name;
        p->level = src->level;
        p->flag = src->flag;
        p->foot = src->foot;
        p->rest_ang.x = src->ang.x;
        p->rest_ang.y = src->ang.y;
        p->rest_ang.z = src->ang.z;
        p->rest_pos.x = src->pos.x;
        p->rest_pos.y = src->pos.y;
        p->rest_pos.z = src->pos.z;
        p->nKeys[0] = zero;
        p->nKeys[1] = zero;
        p->nKeys[2] = zero;
        p->nKeys[3] = zero;
        p->nKeys[4] = zero;
        p->nKeys[5] = zero;
        p->no = i + base;
        p->count = src->count;
        for (j = 0; j < p->count; j++)
            p->child[j] = &nodes[src->list[j] - base];
    }
}
