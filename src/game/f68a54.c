/* FUNC 0x68A54 0x48 */
#include "player.h"

register void *g14 asm("r14");
register void *g15 asm("r15");

extern void armor_piece_push(ArmorPiece *, void *);

/* Both fighters push a piece aside. */
void armor_piece_meet_fighters(ArmorPiece *obj)
{
    if (obj->flag & 1) {
        armor_piece_push(obj, g14);
        armor_piece_push(obj, g15);
    }
}
