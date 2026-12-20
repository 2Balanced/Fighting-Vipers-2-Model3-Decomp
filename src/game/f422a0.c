/* FUNC 0x422A0 0x130 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 39: the fighter takes up the weapon, or puts it back. */
void event_weapon(int a, int b, PartEvent **pp)
{
    PartEvent *p = *pp;
    unsigned char k;

    if (p->head.n == 0) {
        g->weapon_flag = 0;
        g->weapon_mtx1 = 0;
        g->weapon_mtx2 = 0;
    } else {
        k = p->part;
        if (!(g->weapon_flag & 0x20) && (g->flag & 0x2000000))
            k ^= 2;
        if (k & 2)
            g->ball_mask = -4;
        else
            g->ball_mask = -0xD;
        switch (k) {
        case 0x12:
            g->weapon_mtx1 = g->mtx[0][24];
            g->weapon_mtx2 = g->mtx[0][25];
            break;
        case 0xA:
            g->weapon_mtx1 = g->mtx[0][7];
            break;
        case 6:
            g->weapon_mtx1 = g->mtx[0][17];
            break;
        case 0x10:
            g->weapon_mtx1 = g->mtx[0][26];
            g->weapon_mtx2 = g->mtx[0][27];
            break;
        case 8:
            g->weapon_mtx1 = g->mtx[0][11];
            break;
        case 4:
            g->weapon_mtx1 = g->mtx[0][22];
            break;
        default:
            g->weapon_mtx1 = 0;
            break;
        }
        k |= 1;
        g->weapon_flag |= k;
    }
    p++;
    *pp = p;
}
