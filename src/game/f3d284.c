/* FUNC 0x3D284 0x40 */
extern void load_tileset_at(int, int);

/* Loads the tile sets that SUPER K.O. shows with the move, tiles and colours. Nothing calls it. */
void load_tiles_super_ko(void)
{
    load_tileset_at(0x1a, 0x2c);
    load_tileset_at(0x1c, 0x2e);
    load_tileset_at(0x4a, 0xf);
}
