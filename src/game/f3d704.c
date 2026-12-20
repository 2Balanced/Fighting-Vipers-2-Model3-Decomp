/* FUNC 0x3D704 0x40 */
extern void load_tileset_tiles(int, int);

/* Loads the tiles for the end of the game. */
void load_over_tiles(void)
{
    load_tileset_tiles(7, 0x14);
    load_tileset_tiles(0x55, 0x2C);
    load_tileset_tiles(0x40, 0x17);
}
