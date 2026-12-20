/* FUNC 0x494EC 0xC4 */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short);
extern void set_motion_keep_phase(unsigned short);
extern void set_motion(unsigned short);

/* Action 4 (BWALK): walking back. */
void act_walk_back(void)
{
    int a, b;
    MoveList *s;

    a = g->mot_kind;
    b = g->motd_kind;
    s = g->moves;
    if (a & 0x10000000) {
        unsigned short v = s->rise_walk_b;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
    } else if ((a & 0x300000) != 0x300000) {
        if ((b & 0x800000) == 0 && (g->stance_from & 0x80) != 0 && g->flag >= 0)
            set_motion_keep_phase(s->rise_walk_b);
        else
            set_motion(s->walk_b_start);
    } else {
        if (g->flag < 0) {
            if (a & 0x40000000)
                set_motion(s->walk_b);
            else
                g->action.w = 0;
        }
    }
}
