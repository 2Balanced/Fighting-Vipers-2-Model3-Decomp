/* FUNC 0x57BF4 0x84 */
/* RODATA 0xB0EBC */
#include "cloth.h"
#include "player.h"

extern float D_421C48[];
extern float D_429C48[];

/* Empties one piece of cloth. */
void cloth_clear(Player *info, RamObject *data)
{
    float *a, *b, *s, *d;
    int val = info->no;
    int i;

    a = D_421C48 + val * 4096;
    b = D_429C48 + val * 4096;
    s = data->source;
    d = data->points;
    for (i = 0; i < data->count * 3; i++) {
        *a++ = 0;
        *b++ = 0;
        *d++ = *s++;
    }
}
