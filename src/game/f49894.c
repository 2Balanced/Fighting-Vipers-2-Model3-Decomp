/* FUNC 0x49894 0xA0 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);

/* Action 49 (GUARD_BWALK): guarding while walking back. */
void act_guard_walk_back(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *p = g->moves;

    if (a & 0x10000000) {
        unsigned short v = p->guard_rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) == 0x300000) {
        if (g->flag < 0)
            set_motion(p->guard_walk_b);
    } else if (b & 0x800000) {
        set_motion(p->guard_walk_b);
    } else if ((g->stance_from & 0x80) && (g->flag >= 0)) {
        set_motion_keep_phase(p->guard_rise);
    } else {
        set_motion(p->guard_walk_b);
    }
}
