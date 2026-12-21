/* FUNC 0x5479C 0xB0 */
/* RODATA 0xA2590 */
#include "player.h"

register Player *g asm("r14");

extern void copy_pose(float *, float *);
extern unsigned char before_coma;

/* Keeps the pose as it is and begins to go over from it to the new motion. */
int fade_from_pose(int a)
{
    int v = g->mot_kind;

    if (!(v & 0x8000) && ((v & 0x24000) || (v & 0x80040000) == 0x80040000))
        return a;
    copy_pose(&g->mtx[0][0][0], &g->fade_mtx[0][0]);
    g->fade_from = 1.0 / before_coma;
    return a | 0x40;
}
