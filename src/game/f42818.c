/* FUNC 0x42818 0x124 */
#include "player.h"

register Player *g asm("r14");

/* Notes where the body faces and whether the fighter counts as crouching (a motion that goes down or
   comes up changes that half way), and ends a combo when the fighter is free again. */
void player_after_move(void)
{
    int k = g->mot_kind;
    int f = g->flag;
    int t, m, h;

    g->match_won = 0;
    g->last_guarded_no = g->guarded_no;
    if (k & 0x2000000)
        g->act_yang = g->yang + g->mov_yang;
    else
        g->act_yang = g->yang;
    if (g->mot_kind < 0) {
        if (k & 0x10000000) {
                f |= 0x800000;
            } else {
                f &= ~0x800000;
            }
    } else {
        h = g->motd_leng >> 1;
        t = g->mot_coma;
        m = (short)g->stance_from;
        if (k & 0x10000000) {
            if (g->motd_kind & 0x800000)
                f |= 0x800000;
            else if (m & 0x80)
                f |= 0x800000;
            else if (m == 4)
                f |= 0x800000;
            else if (t > h)
                f |= 0x800000;
            else
                f &= ~0x800000;
        } else {
            if (!(m & 0x80))
                f &= ~0x800000;
            else if (t > h)
                f &= ~0x800000;
            else
                f |= 0x800000;
        }
    }
    if ((k & 0x800000) || (k >= 0 && !(f & 0x8000000) && g->down_counter == 0 && g->old_down_counter == 0
            && (g->motd_kind >= 0 || g->mot_coma != g->motd_follow2))) {
        g->combo_cnt = 0;
        g->combo_damage = 0;
    }
    if (!(g->mot_kind & 0x1000))
        g->nage_combo_cnt = 0;
    g->flag = f;
}
