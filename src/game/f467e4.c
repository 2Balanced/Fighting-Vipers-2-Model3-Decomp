/* FUNC 0x467E4 0x248 */
/* RODATA 0xA16B0 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_5813F8;
extern void mtx_push(void), mtx_pop(void);
extern void player_test_walls(Player *), player_touch_wall(Player *, Player *);

/* Tests both fighters against the walls. */
void coli_walls(void)
{
    unsigned int r;

    if (cur->flag & 4)
        return;
    r = D_5813F8 + 0.2;
    mtx_push();
    player_test_walls(g);
    if (cur->wall_break == 0) {
        player_touch_wall(g, g2);
    } else {
        unsigned int x = (float)__builtin_fabs(g->gpos.x);
        unsigned int z = (float)__builtin_fabs(g->gpos.z);

        if ((g->flag & 0x4000000) && x < r && z < r)
            cur->wall_break |= g->touch_org;
    }
    player_test_walls(g2);
    if (cur->wall_break == 0) {
        player_touch_wall(g2, g);
    } else {
        unsigned int x = (float)__builtin_fabs(g2->gpos.x);
        unsigned int z = (float)__builtin_fabs(g2->gpos.z);

        if ((g2->flag & 0x4000000) && x < r && z < r)
            cur->wall_break |= g2->touch_org;
    }
    mtx_pop();
}
