/* FUNC 0x47570 0x270 */
/* RODATA 0xA1708 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern float max_distance_0, max_distance_1, stage_x;
extern void note_max_distance(float *);
extern void player_push_from_wall(Player *);

/* Pushes the fighters back from the walls, except where one is broken. */
void coli_push_from_walls(void)
{
    int s, f, m;
    unsigned int lim, x, z;

    note_max_distance(&max_distance_0);
    s = g->mot_kind2 | g2->mot_kind2;
    f = g->mot_kind | g2->mot_kind;
    if (!(s & 0x100) && (f & 0x3000)) {
        g2->coli_wall.x = g->coli_wall.x = g->coli_wall.x + g2->coli_wall.x;
        g2->coli_wall.z = g->coli_wall.z = g->coli_wall.z + g2->coli_wall.z;
    }
    m = cur->wall_break;
    lim = stage_x + 0.2;
    x = (float)__builtin_fabs(g->gpos.x);
    z = (float)__builtin_fabs(g->gpos.z);
    if (m == 0 || (x < lim && z < lim && (g->touch_org & ~m)))
        player_push_from_wall(g);
    x = (float)__builtin_fabs(g2->gpos.x);
    z = (float)__builtin_fabs(g2->gpos.z);
    if (m == 0 || (x < lim && z < lim && (g2->touch_org & ~m)))
        player_push_from_wall(g2);
    note_max_distance(&max_distance_1);
}
