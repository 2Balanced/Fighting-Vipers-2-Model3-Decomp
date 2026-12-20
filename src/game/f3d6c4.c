/* FUNC 0x3D6C4 0x40 */
extern void load_tileset_at(int, int);

/* Loads the tile sets for the end of the game, tiles and colours. Nothing calls it. */
void load_tiles_over(void)
{
    load_tileset_at(7, 0x14);
    load_tileset_at(0x55, 0x2c);
    load_tileset_at(0x40, 0x17);
}
