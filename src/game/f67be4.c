/* FUNC 0x67BE4 0xCC */
#include "player.h"

register Player *g asm("r14");

extern unsigned char D_58145C, D_581452, D_58145F;
extern unsigned char D_5817FF;
extern void *D_862A4[];
extern void player_set_armor_values(void);
extern void armor_clear_pieces(int, char *, void *);

/* The armour is whole again; in the survival mode it stays as it was. */
void player_reset_armor(void)
{
    if (D_58145C == 1 || D_581452 == 3)
        goto reset;
    if (D_58145F == (1 << g->no))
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
    armor_clear_pieces(0x18, g->pieces, D_862A4[g->chara]);
}
