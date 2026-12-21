/* FUNC 0x43E84 0x158 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern int config_flags, main_mode_mask, game_timer;

/* Takes d from the energy, and with it what the opponent has saved up in guard attacks (ga_damage);
   counts it for the combo and gives the opponent points for it. */
void player_take_damage(short d)
{
    short n, old;

    g->taken_strength = g2->strength;
    if (g->flag & 0x4000000)
        return;
    if (config_flags & 2)
        return;
    n = g->energy;
    g->taken_damage = d;
    old = g->energy;
    if (main_mode_mask & 0x30030C00)
        return;
    if (game_timer == 0)
        return;
    g->combo_damage += d;
    n -= d;
    if (g2->ga_damage != 0) {
        n -= g2->ga_damage;
        g->combo_damage += g2->ga_damage;
        g2->ga_cnt = 0;
        g->ga_cnt = 0;
        g2->ga_damage = 0;
        g->ga_damage = 0;
    }
    if (n <= 0) {
        n = 0;
        g->flag |= 0x4000000;
        if ((g2->mot_kind2 & 8) && (g2->atk_res & 2))
            g2->super_ko |= 1;
        else
            g2->super_ko &= ~1;
    }
    g->energy = n;
    n = old - n;
    if (g2->atk_res & 0xE) {
        if (g->combo_cnt > g->down_combo_cnt)
            g2->vipers += n * (g->combo_cnt + 1);
        else
            g2->vipers += n * (g->down_combo_cnt + 1);
    } else if (g->mot_kind & 0x1000)
        g2->vipers += n * (g->nage_combo_cnt + 1);
}
