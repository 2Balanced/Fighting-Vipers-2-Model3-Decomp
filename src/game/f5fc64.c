/* FUNC 0x5FC64 0x130 */
/* DATA 0x279669 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *player0_ptr, *player1_ptr;
extern unsigned char entry_cursors, entry_last_cursors[], entry_costumes[];
extern signed char fighter_at_cursor(signed char);
extern void player_reset_armor(void);
extern void player_load_textures(unsigned char);
extern void sound_play_game(int);

unsigned char entry_cursor_2 = 10;

/* Loads and shows both fighters, if their costumes had to change as well. */
void entry_show_fighters(int sel)
{
    Player *tbl[2];
    Player *p;
    Entry *o;

    o = cur;
    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    sound_play_game(0xA02C0D);
    if ((sel & 1) || entry_cursors != entry_last_cursors[0]) {
        g = player0_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursors);
        p->color = entry_costumes[0];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(0);
    }
    if ((sel & 2) || entry_cursor_2 != entry_last_cursors[1]) {
        g = player1_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursor_2);
        p->color = entry_costumes[1];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(1);
    }
    g = tbl[o->no];
}
