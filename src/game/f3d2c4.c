/* FUNC 0x3D2C4 0x40 */
extern void load_tileset_tiles(int, int);

/* Loads the tiles that SUPER K.O. shows with the move. */
void load_super_ko_tiles(void)
{
    load_tileset_tiles(0x1a, 0x2c);
    load_tileset_tiles(0x1c, 0x2e);
    load_tileset_tiles(0x4a, 0xf);
}
