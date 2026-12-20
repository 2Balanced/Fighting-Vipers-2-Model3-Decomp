/* FUNC 0x482DC 0xD4 */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

/* Keeps in v how far from the middle of the arena, along x or z, a point of the two bodies has ever
   come, for the debug windows. */
void note_max_distance(float *v)
{
    float *p;
    int i;

    p = g14->points;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
    p = g15->points;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
}
