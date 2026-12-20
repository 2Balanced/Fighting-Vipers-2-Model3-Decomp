/* FUNC 0x45D00 0x6C */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

extern void *player_is_out_of_reach(void *, void *);
extern void *player_attack_hits(void *, void *);
extern void coli_struck_parts(void);
extern void coli_settle_hits(void *, void *);

/* Decides whether the attacks of this frame hit, and whose counts if both do. */
void coli_hits(void)
{
    g14->no_coli = player_is_out_of_reach(g14, g15);
    g15->no_coli = player_is_out_of_reach(g15, g14);
    g14->hits = player_attack_hits(g14, g15);
    g15->hits = player_attack_hits(g15, g14);
    coli_struck_parts();
    coli_settle_hits(g14->hits, g15->hits);
}
