/* FUNC 0x480C4 0x54 */
/* RODATA 0xA1768 */
#include "player.h"

/* Finds the highest and the lowest point of one fighter. */
void player_height(Player *o)
{
    Vec3 *e = o->points;
    float hi = -1000.0f, lo = 1000.0f;
    int i;

    for (i = 0; i < 28; i++, e++) {
        if (e->y > hi)
            hi = e->y;
        if (e->y < lo)
            lo = e->y;
    }
    o->y_min = lo;
    o->y_max = hi;
}
