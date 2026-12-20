/* FUNC 0x497F4 0xA0 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);

/* Action 48 (GUARD_WALK): guarding while walking forward. */
void act_guard_walk(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 0x10000000) {
        v = s->guard_rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) == 0x200000) {
        if (g->flag >= 0)
            return;
        set_motion(s->guard_walk_f);
    } else {
        if ((b & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->guard_rise);
        else
            set_motion(s->guard_walk_f);
    }
}
