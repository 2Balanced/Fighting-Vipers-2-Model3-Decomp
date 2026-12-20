/* FUNC 0x3D4D4 0x58 */
extern void load_tileset_at(int, int);

/* Loads the tiles and colours of the ending. Nothing calls it. */
void load_tiles_ending(void)
{
    load_tileset_at(0x20, 2);
    load_tileset_at(0x16, 3);
    load_tileset_at(0x17, 0xa);
    load_tileset_at(0x54, 0xf);
    load_tileset_at(0x4c, 0x13);
}
