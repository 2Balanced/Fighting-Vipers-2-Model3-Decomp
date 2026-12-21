/* FUNC 0x68768 0x60 */
#include "player.h"

register Player *g asm("r14");
extern unsigned char survival_mode;

/* Pieces still in the air are put on the ground; in the survival mode they are gone at once. Three
   details are what the bytes require. The flags are read once into a local: CSE forgets every value
   read through a pointer after any store through a pointer, and the original reuses the loaded
   flags for both stores. The two tests are separate ifs: as one && they fold into (f & 3) == 1. The
   count is compared with 0U: against a signed 0 the comparison is narrowed to signed char and fold
   turns i-- != 0 into --i != -1. */
void armor_settle_pieces(void)
{
    ArmorPiece *p = g->pieces;
    signed char i = 23;

    do {
        int f = p->flag;

        if (f & 1) {
            if (!(f & 2)) {
                p->pos.y = p->height;
                p->flag = f | 2;
                if (survival_mode)
                    p->flag = f | 6;
            }
        }
        p++;
    } while (i-- != 0U);
}
