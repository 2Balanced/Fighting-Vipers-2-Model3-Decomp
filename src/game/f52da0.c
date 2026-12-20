/* FUNC 0x52DA0 0x38 */
/* DATA 0x274DF4 */
#include "skeleton.h"

extern Object *D_274DB4[];

int D_274DF4[] = {
    0x32FCD4, 0x33934C, 0x331948, 0x337A4C, 0x32E144, 0x33332C, 0x328334, 0x32C844, 0x40040000,
};

/* Tells the eight moving objects where the keys of their motion are unpacked to. */
void keys_set_objects(void)
{
    int i;
    Object *t;

    for (i = 0; i < 8; i++) {
        t = D_274DB4[i];
        t->keys = D_274DF4[i];
        t->used = 0;
    }
}
