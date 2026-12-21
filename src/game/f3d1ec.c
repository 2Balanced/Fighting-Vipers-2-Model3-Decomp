/* FUNC 0x3D1EC 0x88 */
#include "player.h"

extern unsigned short fighter_name_tiles[][16];
extern void load_tileset_colors(unsigned short, int);

/* Loads the colours of both fighters' names. */
void load_fighter_name_colors(Player *a, Player *b)
{
    load_tileset_colors(fighter_name_tiles[a->color][a->chara], 0x2c);
    load_tileset_colors(fighter_name_tiles[b->color][b->chara], 0x2d);
}
