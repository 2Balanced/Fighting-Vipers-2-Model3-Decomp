/* FUNC 0x495B0 0xCC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short n);
extern int set_motion(unsigned short n);
extern void set_motion_keep_phase(unsigned short n);
extern void player_hurry_motion(void);

/* Action 5 (SY_WALK): walking forward while crouching. */
void act_crouch_walk(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (!(a & 0x10000000)) {
        v = s->duck_walk_f;
        if (g->stance_from & 0x80)
            set_motion_turn_phase(v);
        else
            set_motion(v);
        player_hurry_motion();
    } else {
        if ((a & 0x300000) != 0x200000) {
            v = s->crouch_walk_f_start;
            if (g->flag < 0 || (g->stance_from & 0x80))
                set_motion(v);
            else {
                v = s->duck_walk_f;
                if (b & 0x800000)
                    set_motion(v);
                else {
                    set_motion_keep_phase(v);
                    player_hurry_motion();
                }
            }
        } else {
            if (g->flag < 0) {
                if (a & 0x40000000)
                    set_motion(s->crouch_walk_f_start);
                else
                    set_motion(s->crouch_walk_f);
            } else {
                if (!(g->stance_from & 0x80))
                    player_hurry_motion();
            }
        }
    }
}
