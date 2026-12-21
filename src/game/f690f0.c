/* FUNC 0x690F0 0x88 */
#include "cloth.h"
#include "player.h"

register Player *g asm("r14");

extern int ramobj_load();
extern RamObject mirror_objects[];
extern char mirror_memory[];

/* Loads the piece of SANMAN's armour that mirrors its surroundings as a model in memory (kind 2).
   */
void armor_load_mirror_piece(void)
{
    ramobj_load(&mirror_objects[g->no], 0x43A, &mirror_memory[g->no << 15]);
    mirror_objects[g->no].kind = 2;
}
