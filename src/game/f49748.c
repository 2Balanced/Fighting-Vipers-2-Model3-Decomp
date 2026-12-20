/* FUNC 0x49748 0xAC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);

/* Action 8 (TA_GUARD): guarding while standing. */
void act_guard(void)
{
    MoveList *s;
    unsigned short v;

    s = g->moves;
    if (g->mot_kind & 0x10000000) {
        v = s->guard_rise;
        if (g->flag < 0 || (g->stance_from & 0x80))
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if (g->flag & 0x2000) {
        set_motion(s->guard);
    } else {
        v = s->guard_rise;
        if (v != g->mot_num) {
            if (!(g->motd_kind & 0x40000))
                set_motion(s->guard);
            else if (g->stance_from & 0x80)
                set_motion_keep_phase(v);
            else if ((g->motd_kind & 0x200000) || g->flag < 0)
                set_motion(s->guard);
        }
    }
}
