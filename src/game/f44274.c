/* FUNC 0x44274 0xA8 */
#include "player.h"

register Player *g asm("r14");

extern Chara *chara_records[];
extern unsigned char board_switches;
extern void player_blink(void *);

/* Puts in the model of the head with the face shown now. */
void player_set_head(Chara *p)
{
    short **b;
    short *s;

    if ((*(int *)&g->chara & ~0xFFFF) == 0x0E010000)
        p = chara_records[15];
    b = *p->heads;
    if (g->armor_flag & 4)
        s = b[1];
    else
        s = b[0];
    player_blink(p);
    g->models[3] = s[(signed char)g->eyes];
    if (!(g->kao_model & 0x80) && (board_switches & 0x80))
        g->models[3] = s[g->kao_model];
}
