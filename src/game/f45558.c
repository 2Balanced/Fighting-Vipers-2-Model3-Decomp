/* FUNC 0x45558 0x7C */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void fill_word_block(void *, int, int);

/* Clears the tables of touching parts of both fighters. */
void coli_clear_tables(void)
{
    fill_word_block(&g->ball_hits[2], 0x20, 0);
    fill_word_block(&h->ball_hits[2], 0x20, 0);
    fill_word_block(&g->ball_hits[1], 0x20, 0);
    fill_word_block(&h->ball_hits[1], 0x20, 0);
    fill_word_block(&g->ball_hits[0], 0x20, 0);
    fill_word_block(&h->ball_hits[0], 0x20, 0);
}
