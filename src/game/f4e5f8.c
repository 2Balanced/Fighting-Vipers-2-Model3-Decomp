/* FUNC 0x4E5F8 0xD0 */
/* RODATA 0xA1DF8 */
#include "player.h"

register Player *g asm("r14");

const signed char free_kinds[][3] = {
    {4, 12, 5},
    {8, 8, 9},
};

/* How many frames are left until the fighter can act. */
short frames_until_free(signed char idx)
{
    int a, b;
    short r, t;
    signed char v;

    a = g->motd_follow2;
    b = g->motd_leng;
    r = 0;
    if (a <= 0)
        a = b;
    else if (a > b)
        a = b;
    b = g->mot_coma;
    v = free_kinds[idx][0];
    if (b <= a) {
        r = a - b;
        if (g->mot_kind & 0x20000) {
            v = free_kinds[idx][2];
            if (idx != 0)
                t = g->down_extra + g->down_counter;
            else
                t = g->down_extra + (signed char)g->motd_damage;
            r += t;
        } else
            v = free_kinds[idx][1];
    }
    g->free_kind = v;
    return r;
}
