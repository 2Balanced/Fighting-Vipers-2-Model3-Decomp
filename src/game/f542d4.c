/* FUNC 0x542D4 0xC0 */
/* RODATA 0xA2588 */
#include "skeleton.h"

extern float *D_580CF4;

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
        z = *D_580CF4++;
        break;
    case 2:
        y = *D_580CF4++;
        z = *D_580CF4++;
        x = y;
        break;
    case 3:
        x = *D_580CF4++;
        y = *D_580CF4++;
        z = *D_580CF4++;
        break;
    }
    v->in = x;
    v->out = y;
    v->v = z;
}
