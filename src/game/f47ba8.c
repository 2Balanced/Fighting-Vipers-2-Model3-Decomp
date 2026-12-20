/* FUNC 0x47BA8 0xAC */
#include "player.h"

/* Moves a fighter and the points of the body. */
void player_move_by(Player *p, float dx, float dy, float dz)
{
    Vec3 *v;
    unsigned int i;

    p->coli_total.x += dx;
    p->coli_total.y += dy;
    p->pos.x += dx;
    p->coli_total.z += dz;
    p->pos.z += dz;
    p->gpos.x += dx;
    p->gpos.z += dz;
    v = p->points;
    for (i = 0; i < p->ball_count; i++, v++) {
        v->x += dx;
        v->y += dy;
        v->z += dz;
    }
}
