/* FUNC 0x491F0 0xEC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void set_motion_turn_phase(unsigned short n);
extern void set_motion_keep_phase(unsigned short n);
extern int set_motion(unsigned short x);

/* Action 1 (KAMAE): standing, or the way back to it. */
void act_stand(void)
{
    int a = g->mot_kind;
    int b = g->motd_kind;
    MoveList *s = g->moves;
    unsigned short v;

    if (a & 4) {
        if (g->flag >= 0)
            return;
        set_motion(s->bike);
        return;
    }
    if (a & 0x10000000) {
        v = s->rise;
        if (g->stance_from & 0x80)
            set_motion(v);
        else
            set_motion_turn_phase(v);
        return;
    }
    if (a & 0x400000)
        return;
    if (g->flag & 0x2000) {
        set_motion(s->stand);
        return;
    }
    v = s->rise;
    if (g->mot_num == v)
        return;
    if (g->stance_from & 0x80) {
        if (b & 0x800000)
            v = s->stand;
        set_motion_keep_phase(v);
        return;
    }
    if ((b & 0x840000) == 0x40000) {
        v = s->guard_end;
        if (a & 0x40000000)
            set_motion_turn_phase(v);
        else
            set_motion(v);
        return;
    }
    if (a & 0x20000000) {
        if (!(a & 8))
            return;
        if (g->next_move != 0)
            return;
    }
    set_motion(s->stand);
}
