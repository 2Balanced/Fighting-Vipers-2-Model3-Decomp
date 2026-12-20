/* FUNC 0x3D52C 0x58 */
extern void load_tileset_tiles(int, int);

/* Loads the tiles of the ending. */
void load_ending_tiles(void)
{
    load_tileset_tiles(0x20, 2);
    load_tileset_tiles(0x16, 3);
    load_tileset_tiles(0x17, 0xa);
    load_tileset_tiles(0x54, 0xf);
    load_tileset_tiles(0x4c, 0x13);
}
