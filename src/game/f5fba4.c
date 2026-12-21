/* FUNC 0x5FBA4 0xC0 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *player0_ptr;
extern Player *player1_ptr;
extern signed char entry_cursors[];
extern signed char entry_costumes[];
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

    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    o = cur;
    sound_play_game(0xA02C0D);
    g = tbl[o->no];
    p = g;
    p->chara = fighter_at_cursor(entry_cursors[o->no]);
    p->color = entry_costumes[o->no];
    player_reset_armor();
    p->flag &= ~1;
    player_load_textures(o->no);
}
