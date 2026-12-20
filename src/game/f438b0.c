/* FUNC 0x438B0 0xF4 */
/* RODATA 0xA1578 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Command 14: damage that depends on the distance: the attack's own at one, another at a second,
   and a straight line between the two, over a third in the middle if there is one. */
DistanceCmd *move_damage_by_distance(DistanceCmd *p)
{
    float hi = p->from, lo = p->to, mid, x, t;
    unsigned char a = p->damage;
    unsigned char m = p->middle_damage;
    unsigned char b = g->motd_damage;
    unsigned char n = b;

    mid = p->middle;
    x = g->en_dist;
    if (hi < lo) {
        b = a;
        a = n;
        t = hi;
        hi = lo;
        lo = t;
    }
    if (x < lo) {
        g->motd_damage = a;
    } else if (x > hi) {
        g->motd_damage = b;
    } else {
        if (m != 0) {
            if (mid > x) {
                b = m;
                hi = mid;
            } else {
                a = m;
                lo = mid;
            }
        }
        g->motd_damage = a + (b - a) * (x - lo) / (hi - lo);
    }
    return p + 1;
}
