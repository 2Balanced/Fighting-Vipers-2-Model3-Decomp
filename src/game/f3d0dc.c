/* FUNC 0x3D0DC 0x88 */
#include "player.h"

extern unsigned short D_A12D8[][16];
extern void load_tileset_at(unsigned short, int);

/* Loads the tile sets with the names of both fighters. Nothing calls it. */
void load_tiles_fighter_names(Player *a, Player *b)
{
    load_tileset_at(D_A12D8[a->color][a->chara], 0x2c);
    load_tileset_at(D_A12D8[b->color][b->chara], 0x2d);
}
