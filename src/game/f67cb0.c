/* FUNC 0x67CB0 0x12C */
#include "player.h"

register Player *g asm("r14");

extern Chara *D_7F9CC[];
extern int D_58142C;
extern unsigned char D_58145F;
extern void armor_settle_pieces(void);

/* The strength and the weight of the armour, by fighter and number of rounds. */
void player_set_armor_values(void)
{
    Chara *p = D_7F9CC[g->chara];
    int n;

    if (D_58142C == 0)
        D_58142C = 1;
    if (D_58145F == 1 << g->no)
        n = 4;
    else
        n = D_58142C;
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
