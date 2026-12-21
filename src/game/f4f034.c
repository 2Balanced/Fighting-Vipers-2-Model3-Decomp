/* FUNC 0x4F034 0x44 */
/* DATA 0x2749E4 */
#include "player.h"

register Player *g asm("r14");

/* Which of the four sides of the ring lies in a direction, by the upper four bits of the angle; -1
   between two sides. */
signed char wall_by_direction[] = {0, -1, -1, 1, 1, -1, -1, 2, 2, -1, -1, 3, 3, -1, -1, 0};

/* Notes which wall lies in direction d, and sets bit c if it is nearer than f. */
int wall_in_direction(int a, signed char *out, int b, int c, unsigned int d, float f)
{
    int v;

    v = (d >> 12) & 0xF;
    v = wall_by_direction[v];
    if (v == -1)
        return b;
    *out = v;
    if (g->remain[v] < f)
        b |= c;
    return b;
}
