/* FUNC 0x45D6C 0x134 */
#include "player.h"

/* -1 if the attack's height goes past the fighter p, who is crouching, lying or jumping, else 0. */
int player_is_out_of_reach(Player *p, Player *q)
{
    int t = q->attk_point;
    int f = p->mot_kind;
    int w = p->flag;
    int b = f & 0x800000;
    int c = f & 0x10000000;

    if (t == 0 && c) {
        if (!b && !(f & 0x20000000))
            return -1;
    }
    if (t == 7 && c) {
        if (!b)
            return -1;
    }
    if (t == 8 && c) {
        if (f & 0x8080000)
            return -1;
        if (!b)
            return -1;
    }
    if (t == 9 && c) {
        if (f & 0x8000000)
            return -1;
        if (f & 0x80000)
            return -1;
        if (!c)
            return -1;
    }
    if (f & 0x18000) {
        if (t != 4 && t != 9)
            return -1;
    }
    if ((w & 0x20000000) && !(f & 0x20000)) {
        if (t == 2 || t == 6 || t == 5) {
            if (f & 0x8080000)
                return -1;
        }
    }
    return 0;
}
