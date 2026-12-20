/* FUNC 0x42610 0x60 */
#include "move.h"

extern void trail_start(int, int, char *, char *);

/* Event 49: starts the trail of a weapon or a limb. */
void event_trail(int a, int b, TrailEvent **pp)
{
    TrailEvent *r = *pp;

    trail_start(r->head.n, r->frames, r->edge1, r->edge2);
    r++;
    *pp = r;
}
