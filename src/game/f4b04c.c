/* FUNC 0x4B04C 0xF8 */
/* RODATA 0xA1C30 */
#include "player.h"

register Player *g asm("r14");

/* Follows the path of the jump to the height the fighter has now; the speed and the frames left
   there go on. 0 if it never gets there. */
int wall_jump_set_height(short a)
{
    int n;
    int k;
    short i;
    float fn;
    float d;
    float v;
    float x;
    float gr;
    float lim;

    k = g->air_time + a;
    n = (unsigned char)k;
    fn = n;
    d = fn + 1.0;
    gr = g->gravity;
    v = (gr - g->acc.y) * d * 0.5;
    v += (g->land_height - 1.2) / d;
    g->air_time = k;
    lim = g->pos.y;
    x = 1.2f;
    i = 1;
    for (;;) {
        if (i > n)
            return 0;
        x += v;
        v -= gr;
        if (lim > x) {
            if (i++ >= 100)
                return 0;
        } else {
            g->spd.y = v;
            g->land_time = (signed char)(n - i);
            return 1;
        }
    }
}
