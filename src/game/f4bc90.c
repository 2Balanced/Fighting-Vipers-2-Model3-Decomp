/* FUNC 0x4BC90 0x304 */
/* RODATA 0xA1CEC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern Vec3 scratch_vec;
extern int set_motion(unsigned short);
extern void measure_room_to_roll(void);
extern void rise_with_move(char *, unsigned char);

/* Action 11 (RISE): lies on the ground, then gets up: on the spot, backwards, or to a side with room
   for it. */
void act_rise(void)
{
    int f = g->mot_kind;
    int k = g->action.w;
    MoveList *p, *q;
    short t, u;
    float x, y;

    switch (g->step) {
    case 0:
        f |= 0x408000;
        g->mot_kind = f;
        g->script = 0;
        g->step = 1;
    case 1:
        q = g->moves;
        if (!(g->flag & 0x2000))
            break;
        set_motion(f & 0x100 ? q->lie_face_down : q->lie);
        if ((g->flag & 0x4000000) || g->energy <= 0) {
            g->step = 5;
            g->down_combo_cnt = 0;
            break;
        }
        g->rise_presses = 0;
        g->step = 2;
    case 2:
        t = g->down_counter;
        u = g->rise_presses;
        if (t > 0 && t > u * 4) {
            t--;
            if (t <= 0) {
                g->flag &= ~0x8000000;
                t = 0;
            }
            g->down_counter = t;
            break;
        }
        g->down_counter = 0;
        g->down_combo_cnt = 0;
        g->combo_cnt = 0;
        g->action_time = 0;
        g->combo_damage = 0;
        g->step = 3;
        g->flag &= ~0x8000000;
    case 3:
        if (g->action.h[1] == 0 && g->action_time <= 0x27)
            break;
        g->flag &= ~4;
        p = g->moves;
        g->flag &= ~0x2000000;
        if (k & 2)
            rise_with_move(p->get_up_hands, 1);
        else if (k & 4)
            rise_with_move(p->get_up, 2);
        else if (k & 8)
            rise_with_move(p->get_up_back, 3);
        else {
            measure_room_to_roll();
            x = scratch_vec.x;
            y = scratch_vec.y;
            if (k & 0x10) {
                if (k & 0x40) {
                    if (x >= 10000.0f) {
                        if (y >= 10000.0f)
                            rise_with_move(p->get_up, 0);
                        else
                            rise_with_move(p->get_up_left, 5);
                    } else
                        rise_with_move(p->get_up_right, 4);
                } else if (k & 0x20) {
                    if (y >= 10000.0f) {
                        if (x >= 10000.0f)
                            rise_with_move(p->get_up, 0);
                        else
                            rise_with_move(p->get_up_right, 4);
                    } else
                        rise_with_move(p->get_up_left, 5);
                } else if (x > y) {
                    if (x >= 10000.0f)
                        rise_with_move(p->get_up_right, 4);
                    else
                        rise_with_move(p->get_up, 0);
                } else {
                    if (y >= 10000.0f)
                        rise_with_move(p->get_up_left, 5);
                    else
                        rise_with_move(p->get_up, 0);
                }
            } else
                rise_with_move(p->get_up, 0);
        }
        g->step = 4;
        break;
    case 4:
        if (!(f & 0x20000000)) {
            if (!(g->flag & 0x10))
                break;
            f &= 0x7FFFFFFF;
            g->mot_kind = f;
        }
        g->action.w = 0;
        break;
    case 5:
        break;
    }
}
