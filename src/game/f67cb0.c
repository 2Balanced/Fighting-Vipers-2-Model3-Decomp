/* FUNC 0x67CB0 0x12C */
#include "player.h"

register Player *g asm("r14");

extern Chara *chara_records[];
extern int rounds_to_win;
extern unsigned char survival_mode;
extern void armor_settle_pieces(void);

/* The strength and the weight of the armour, by fighter and number of rounds. */
void player_set_armor_values(void)
{
    Chara *p = chara_records[g->chara];
    int n;

    if (rounds_to_win == 0)
        rounds_to_win = 1;
    if (survival_mode == 1 << g->no)
        n = 4;
    else
        n = rounds_to_win;
    g->limit_u = p->limit_u * n;
    g->limit_d = p->limit_d * n;
    g->weight_h = g->weight_all = p->weight_h;
    g->weight_u = p->weight_u;
    g->weight_d = p->weight_d;
    g->weight_all = g->weight_h + g->weight_u + g->weight_d;
    if (!(g->armor_flag & 4))
        g->weight_all += g->weight_u;
    if (!(g->armor_flag & 8))
        g->weight_all += g->weight_d;
    if (g->armor_flag & 4) {
        if (g->armor_flag & 8)
            g->flag |= 2;
    }
    g->armor_flag &= ~0x30;
    armor_settle_pieces();
}
