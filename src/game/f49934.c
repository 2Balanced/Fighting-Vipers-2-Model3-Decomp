/* FUNC 0x49934 0xB4 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);
extern void player_hurry_motion(void);

/* Action 9 (SY_GUARD): guarding while crouching. */
void act_crouch_guard(void)
{
    MoveList *p = g->moves;
    unsigned short v;

    if (!(g->mot_kind & 0x10000000)) {
        v = p->guard_duck;
        if (g->flag < 0) {
            set_motion(v);
            return;
        }
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
    } else {
        if (g->flag & 0x2000) {
            set_motion(p->guard_crouch);
            return;
        }
        v = p->guard_duck;
        if (v != g->mot_num) {
            if (g->stance_from & 0x80) {
                if (!(g->motd_kind & 0x40000))
                    set_motion(p->guard_crouch_start);
                return;
            }
            set_motion_keep_phase(v);
        }
    }
    player_hurry_motion();
}
