/* FUNC 0x48118 0x38 */
#include "player.h"

register Player *g asm("r14");

extern void transform_32_points(float (*)[12], Vec3 *);

/* Keeps the points of the body as the last ones and makes the new ones from the matrices. The
   temporary holds points, not old_points. */
void player_make_points(void)
{
    Vec3 *t = g->points;

    g->points = g->old_points;
    g->old_points = t;
    transform_32_points(g->mtx[0], g->points);
}
