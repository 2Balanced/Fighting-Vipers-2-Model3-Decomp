/* FUNC 0x3D7AC 0x28 */
extern int load_tileset_tiles(int, int);

/* Loads the tiles for continuing. */
void load_continue_tiles(void)
{
    load_tileset_tiles(0x55, 0x2C);
}
