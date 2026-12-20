/* FUNC 0x690F0 0x88 */
#include "cloth.h"
#include "player.h"

register Player *g asm("r14");

extern int ramobj_load();
extern RamObject D_473048[];
extern char D_473188[];

/* Loads the piece of SANMAN's armour that mirrors its surroundings as a model in memory (kind 2).
   */
void armor_load_mirror_piece(void)
{
    ramobj_load(&D_473048[g->no], 0x43A, &D_473188[g->no << 15]);
    D_473048[g->no].kind = 2;
}
