/* FUNC 0x330D0 0xB8 */
#include "ppc.h"

extern int model_addresses[];
extern unsigned int model_count;
extern void wait_vblank(void);
extern void real3d_flush(int);
extern void database_load_nodes(void *);

/* Loads a file of further models, which get the numbers from idx on. */
void database_add(unsigned int *p, int idx)
{
    unsigned int count, val, i;
    unsigned int *q;

    count = LOAD_LE32(p);
    q = p + 1;
    val = LOAD_LE32(q++);
    if (count == val) {
        for (i = 0; i < count; i++)
            model_addresses[idx + i] = LOAD_LE32(q++) & 0xFFFFFF;
        model_count += count;
        wait_vblank();
        real3d_flush(2);
        wait_vblank();
        wait_vblank();
        database_load_nodes(q);
        real3d_flush(2);
        wait_vblank();
        wait_vblank();
    }
}
