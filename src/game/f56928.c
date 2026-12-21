/* FUNC 0x56928 0x78 */
#include "model.h"
#include "ppc.h"

extern ModelNode *next_node;

/* Counts the nodes of a model. They are 0x28 bytes each and stored in order at next_node: each call
   takes the next one. Bit 0x1000000 says in the first of its little-endian words that no node hangs
   on it, in the second that it is the last on its level.
   The count is the return value: each call's result goes straight back in as the next call's first
   argument, which is why r3 is not set again for the second call. */
int count_nodes(int n, int d)
{
    ModelNode *p = next_node;
    unsigned int a = LOAD_LE32(&p->polygons);
    unsigned int b = LOAD_LE32(&p->next);

    next_node = p + 1;
    n++;
    if (!(a & 0x1000000))
        n = count_nodes(n, d + 1);
    if (!(b & 0x1000000))
        n = count_nodes(n, d);
    return n;
}
