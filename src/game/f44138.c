/* FUNC 0x44138 0x13C */
/* DATA 0x2748D0 */
#include "player.h"

extern Chara *D_7F9CC[];
extern unsigned char D_2748B8[], D_2748BC[];
extern int D_2750DC, D_2750E0, D_2750D4, D_2750CC, D_2750C8, D_2750C4;
extern void texture_load(int, int, int, int);
extern void texture_queue_clear();

extern Player *D_7511C[];
extern Player *D_75120[];

/* Where the addresses of the two fighters' records are kept. The last two words aren't used here. */
Player **D_2748D0[] = {D_7511C, D_75120, (Player **)0x3B23D70A, (Player **)0x3D000000};

/* Loads the costume's textures if the fighter or the costume has changed. */
void player_load_textures(unsigned char no)
{
    Player *p = *D_2748D0[no];
    Chara *c;

    if (p->chara != D_2748B8[no] || p->color != D_2748BC[no]) {
        D_2748B8[no] = p->chara;
        D_2748BC[no] = p->color;
        c = D_7F9CC[p->chara];
        texture_load(c->textures[p->color], 0, 0, no);
        if (c->more_textures[p->color] != 0xFF)
            texture_load(c->more_textures[p->color], 0, 0, no + 3);
        else
            texture_queue_clear(no + 3);
        D_2750DC = 0;
        D_2750E0 = 0;
        D_2750D4 = 0;
        D_2750CC = 0;
        D_2750C8 = 0;
        D_2750C4 = 0;
    }
}
