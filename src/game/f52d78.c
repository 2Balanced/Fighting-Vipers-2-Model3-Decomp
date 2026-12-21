/* FUNC 0x52D78 0x28 */
#include "skeleton.h"

extern int *key_pool_used;  /* next free index */
extern Key *key_pool;     /* the pool */

/* Takes keys from a pool; returns the first. */
Key *keys_take(int count)
{
    int n = *key_pool_used;
    Key *e = key_pool + n;

    *key_pool_used = n + count;
    return e;
}
