/* FUNC 0x3D344 0x4C */
extern void load_tileset_at(int, int);

/* Loads the tile sets that SUPER K.O. has replaced, tiles and colours. Nothing calls it. */
void load_tiles_after_super_ko(void)
{
    load_tileset_at(0x43, 0x2E);
    load_tileset_at(0x59, 0x2F);
    load_tileset_at(9, 0x30);
    load_tileset_at(8, 0xF);
}
