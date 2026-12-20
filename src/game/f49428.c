/* FUNC 0x49428 0xC4 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);

/* Action 3 (WALK): walking forward. */
void act_walk(void)
{
    int w6C = g->mot_kind;
    int w19E0 = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (w6C & 0x10000000) {
        v = s->rise_walk_f;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((w6C & 0x300000) != 0x200000) {
        if ((w19E0 & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->rise_walk_f);
        else
            set_motion(s->walk_f_start);
    } else {
        if (g->flag < 0) {
            if (w6C & 0x40000000)
                set_motion(s->walk_f);
            else
                g->action.w = 0;
        }
    }
}
