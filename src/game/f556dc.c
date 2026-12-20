/* FUNC 0x556DC 0x9C */
/* RODATA 0xA2600 */
#include "coli.h"
#include "player.h"

register Player *g asm("r14");

extern Coli *D_75124;
extern int vec_clear();

/* Sets head, chest, hands and feet of one fighter back. */
void player_clear_give_way(void)
{
    int zero = 0;

    vec_clear(&g->kao);
    vec_clear(&g->mune);
    vec_clear(&g->te_r);
    vec_clear(&g->te_l);
    vec_clear(&g->asi_r);
    vec_clear(&g->asi_l);
    g->kao_wait = zero;
    g->mune_wait = zero;
    g->te_r_wait = zero;
    g->te_l_wait = zero;
    g->asi_r_wait = zero;
    g->asi_l_wait = zero;
    D_75124->coli_sink_r = 0.0f;
    D_75124->coli_sink_e = 0.0f;
}
