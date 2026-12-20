/* FUNC 0x49364 0xC4 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short n);
extern void set_motion_keep_phase(unsigned short n);
extern int set_motion(unsigned short x);
extern void player_hurry_motion(void);

/* Action 2 (SYAGAMI): crouching. */
void act_crouch(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 0x10000000) {
        if (a & 0x400000)
            return;
        if (g->flag & 0x2000) {
            set_motion(s->crouch);
            return;
        }
        v = s->duck;
        if (v != g->mot_num) {
            if (!(g->stance_from & 0x80)) {
                if (b & 0x800000)
                    v = s->crouch;
                set_motion_keep_phase(v);
            } else if (b & 0x40000) {
                v = s->guard_crouch_end;
                if (a & 0x40000000)
                    set_motion_turn_phase(v);
                else
                    set_motion(v);
                return;
            } else {
                if (!(a & 0x20000000))
                    set_motion(s->crouch);
                return;
            }
        }
    } else {
        v = s->duck;
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
    }
    player_hurry_motion();
}
