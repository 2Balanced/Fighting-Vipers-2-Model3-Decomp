/* FUNC 0x67BE4 0xCC */
#include "player.h"

register Player *g asm("r14");

extern unsigned char match_no, round_end, survival_mode;
extern unsigned char D_5817FF;
extern void *armor_starts[];
extern void player_set_armor_values(void);
extern void armor_clear_pieces(int, char *, void *);

/* The armour is whole again; in the survival mode it stays as it was. */
void player_reset_armor(void)
{
    if (match_no == 1 || round_end == 3)
        goto reset;
    if (survival_mode == (1 << g->no))
        return;
reset:
    g->armor_flag = 0;
    g->damage_u = 0;
    g->damage_d = 0;
    g->match_won = 0;
    g->burst_frame = 0;
    g->burst = 0;
    g->flag = g->flag & ~2;
    player_set_armor_values();
    D_5817FF = 0;
    armor_clear_pieces(0x18, g->pieces, armor_starts[g->chara]);
}
