/* FUNC 0x5484C 0x180 */
/* RODATA 0xA25A0 */
#include "player.h"

register Player *g asm("r14");

extern void turn_pose(void *, void *, short);

/* Begins to go over to the stance that follows on this motion. */
int fade_to_stance(int a, int b)
{
    char *q = g->fade_mtx;
    char *s;
    short c;

    switch ((short)g->stance_to) {
    case 0:
        if (b != 0)
            s = ((char *)g->stances[5]);
        else
            s = ((char *)g->stances);
        break;
    case 0x80:
        if (b != 0)
            s = ((char *)g->stances[6]);
        else
            s = ((char *)g->stances[1]);
        break;
    case 3:
        if (b != 0)
            s = ((char *)g->stances[7]);
        else
            s = ((char *)g->stances[2]);
        break;
    case 0x83:
        if (b != 0)
            s = ((char *)g->stances[8]);
        else
            s = ((char *)g->stances[3]);
        break;
    case 4:
        if (b != 0)
            s = ((char *)g->stances[9]);
        else
            s = ((char *)g->stances[4]);
        break;
    case 1:
    case 2:
    case 0x7F:
    case 0x81:
    case 0x82:
    default:
        return a;
    }
    c = 0;
    if ((g->motd_kind & 0x2000800) != 0x800)
        c = -g->mov_yang;
    turn_pose(s, q, c);
    g->fade_to = 1.0 / g->after_coma;
    return a | 0x20;
}
