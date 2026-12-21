/* FUNC 0x687C8 0x64 */
#include "player.h"

register Player *g asm("r14");

extern void *armor_starts[];
extern void armor_clear_pieces(int, ArmorPiece *, void *);

/* No piece is shown. */
void armor_hide_pieces(void)
{
    signed char i;
    ArmorPiece *p;

    armor_clear_pieces(0x18, g->pieces, armor_starts[g->chara]);
    i = 0;
    p = g->pieces;
    do {
        p->flag |= 7;
        p++;
    } while (++i < 24);
}
