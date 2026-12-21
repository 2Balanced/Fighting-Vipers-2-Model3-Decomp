/* FUNC 0x542D4 0xC0 */
/* RODATA 0xA2588 */
#include "skeleton.h"

extern float *unpack_values;

/* Reads the numbers of one key: none, the value, one slope for both sides and the value, or both
   slopes and the value. */
void key_unpack(int n, Key *v)
{
    float x, y, z;

    z = 0.0f;
    y = 0.0f;
    x = 0.0f;
    switch (n) {
    case 0:
        break;
    case 1:
        z = *unpack_values++;
        break;
    case 2:
        y = *unpack_values++;
        z = *unpack_values++;
        x = y;
        break;
    case 3:
        x = *unpack_values++;
        y = *unpack_values++;
        z = *unpack_values++;
        break;
    }
    v->in = x;
    v->out = y;
    v->v = z;
}
