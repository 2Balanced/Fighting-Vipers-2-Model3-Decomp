/* FUNC 0x43FDC 0xC4 */
#include "player.h"

register Player *g asm("r14");

extern void player_set_head(int *);
extern void player_set_hands(int *);

/* Copies the list of the character's models, which depends on the armour that is left, and puts
   head and hands in. */
void player_set_models(Chara *p)
{
    int idx = g->armor_flag;
    int i;
    int *s, *d;

    idx = (idx >> 2) & 3;
    s = p->models[idx];
    d = g->models;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    s = p->shadows[idx];
    d = g->shadow_models;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    if ((*(int *)&g->chara & 0xFFFF0000) == 0x0E010000 && (g->armor_flag & 4) == 0)
        g->shadow_models[3] = 0x14AA;

    player_set_head(p);
    player_set_hands(p);
}
