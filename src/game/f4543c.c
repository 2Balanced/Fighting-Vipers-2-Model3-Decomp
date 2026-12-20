/* FUNC 0x4543C 0x11C */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void fill_word_block(void *, int, int);
extern void copy_word_block(void *, void *, int);

/* Starts new tables of touching parts: the two of this frame go together into the third, and the
   bodies' points are kept as the last ones. */
void coli_next_tables(void)
{
    int *a = g->ball_hits[2], *b = g->ball_hits[1], *c = g->ball_hits[0];
    int *d = g2->ball_hits[2], *e = g2->ball_hits[1], *f = g2->ball_hits[0];
    int i;
    void *t;

    for (i = 0; i < 32; i++, a++, b++, c++, d++, e++, f++) {
        *a = *b | *c;
        *d = *e | *f;
    }
    fill_word_block(g->ball_hits[1], 32, 0);
    fill_word_block(g2->ball_hits[1], 32, 0);
    fill_word_block(g->ball_hits[0], 32, 0);
    fill_word_block(g2->ball_hits[0], 32, 0);
    t = g->coli_points;
    g->coli_points = g->coli_old_points;
    g->coli_old_points = t;
    t = g2->coli_points;
    g2->coli_points = g2->coli_old_points;
    g2->coli_old_points = t;
    copy_word_block(g->coli_points, g->points, 0x60);
    copy_word_block(g2->coli_points, g2->points, 0x60);
    copy_word_block(g->old_mid_points, g->mid_points, 0x60);
    copy_word_block(g2->old_mid_points, g2->mid_points, 0x60);
}
