/* FUNC 0x5FC64 0x130 */
/* DATA 0x279669 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *D_7511C, *D_75120;
extern unsigned char D_279668, D_27966C[], D_279670[];
extern signed char fighter_at_cursor(signed char);
extern void player_reset_armor(void);
extern void player_load_textures(unsigned char);
extern void sound_play_game(int);

unsigned char D_279669 = 10;

/* Loads and shows both fighters, if their costumes had to change as well. */
void entry_show_fighters(int sel)
{
    Player *tbl[2];
    Player *p;
    Entry *o;

    o = cur;
    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    sound_play_game(0xA02C0D);
    if ((sel & 1) || D_279668 != D_27966C[0]) {
        g = D_7511C;
        p = g;
        p->chara = fighter_at_cursor(D_279668);
        p->color = D_279670[0];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(0);
    }
    if ((sel & 2) || D_279669 != D_27966C[1]) {
        g = D_75120;
        p = g;
        p->chara = fighter_at_cursor(D_279669);
        p->color = D_279670[1];
        player_reset_armor();
        p->flag &= ~1;
        player_load_textures(1);
    }
    g = tbl[o->no];
}
