/* FUNC 0x4EEDC 0x158 */
/* RODATA 0xA1E68 */
#include "player.h"

register Player *g asm("r14");

extern int wall_in_direction(Player *, signed char *, int, int, unsigned int, float);

/* Which walls are close enough for a throw at the wall. */
int wall_throw_flags(int x, int f, int w)
{
    short d = g->act_yang;
    short e = g->en_dir_yang;
    int r = 0;
    unsigned int a;

    g->wall_right = g->wall_left = g->wall_back = g->wall_front = -1;
    a = d & 0x3FFF;
    if (a > 0xFFF) {
        if (a <= 0x3000)
            return f;
    }
    r = wall_in_direction(g, &g->wall_front, r, 0x80, d, 1.4f);
    r = wall_in_direction(g, &g->wall_back, r, 0x40, d - 0x8000, 1.2f);
    r = wall_in_direction(g, &g->wall_right, r, 0x10, d + 0x4000, 1.4f);
    f |= wall_in_direction(g, &g->wall_left, r, 0x20, d - 0x4000, 1.4f);
    if (f & 0xF0) {
        if ((unsigned short)(d - e + 0xFFF) <= 0x1FFE) {
            if ((f | w) < 0)
                f |= 8;
            else if ((f | w) & 0x40000000)
                f |= 4;
            else if ((f | w) & 0x2000000)
                f |= 2;
        }
    }
    return f;
}
