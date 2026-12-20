/* FUNC 0x5FBA4 0xC0 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *D_7511C;
extern Player *D_75120;
extern signed char D_279668[];
extern signed char D_279670[];
extern void sound_play_game(int);
extern signed char fighter_at_cursor(signed char i);
extern void player_reset_armor(void);
extern void player_load_textures(unsigned char);

/* The fighter under the player's cursor is loaded and shown. */
void entry_show_fighter(void)
{
    Player *tbl[2];
    Entry *o;
    Player *p;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    o = cur;
    sound_play_game(0xA02C0D);
    g = tbl[o->no];
    p = g;
    p->chara = fighter_at_cursor(D_279668[o->no]);
    p->color = D_279670[o->no];
    player_reset_armor();
    p->flag &= ~1;
    player_load_textures(o->no);
}
