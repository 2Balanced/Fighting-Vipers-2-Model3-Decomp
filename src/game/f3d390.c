/* FUNC 0x3D390 0x4C */
extern void load_tileset_tiles(int, int);

/* Loads the tiles that SUPER K.O. has replaced. */
void load_after_super_ko_tiles(void)
{
    load_tileset_tiles(0x43, 0x2E);
    load_tileset_tiles(0x59, 0x2F);
    load_tileset_tiles(9, 0x30);
    load_tileset_tiles(8, 0xF);
}
