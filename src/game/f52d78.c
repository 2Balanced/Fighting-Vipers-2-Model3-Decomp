/* FUNC 0x52D78 0x28 */
#include "skeleton.h"

extern int *D_580D10;       /* next free index */
extern Key *D_580CF8;     /* the pool */

/* Takes keys from a pool; returns the first. */
Key *keys_take(int count)
{
    int n = *D_580D10;
    Key *e = D_580CF8 + n;

    *D_580D10 = n + count;
    return e;
}
