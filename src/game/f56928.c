/* FUNC 0x56928 0x78 */
#include "ppc.h"

typedef struct {
    char pad[0x1C];
    unsigned int a;         /* 0x1C, little-endian */
    unsigned int b;         /* 0x20, little-endian */
    char pad2[4];
} Node;                     /* 0x28 */

extern Node *D_580D34;

/* Walks a tree of 0x28-byte nodes stored in order at D_580D34, counting
   them: each call takes the next node, and its two little-endian words say
   (bit 0x1000000 clear) whether a child follows, the first one level deeper.
   The count is the return value: each call's result goes straight back in as
   the next call's first argument, which is why r3 is not set again for the
   second call. */
int F_56928(int n, int d)
{
    Node *p = D_580D34;
    unsigned int a = LOAD_LE32(&p->a);
    unsigned int b = LOAD_LE32(&p->b);

    D_580D34 = p + 1;
    n++;
    if (!(a & 0x1000000))
        n = F_56928(n, d + 1);
    if (!(b & 0x1000000))
        n = F_56928(n, d);
    return n;
}
