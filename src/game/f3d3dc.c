/* FUNC 0x3D3DC 0x5C */
extern void load_tileset_colors(int, int);
extern void load_tile_colors(void *, int);
extern char adv_tile_colors[];

/* Loads the colours of the tiles that SUPER K.O. has replaced. */
void load_after_super_ko_colors(void)
{
    load_tileset_colors(0x43, 0x2E);
    load_tileset_colors(0x59, 0x2F);
    load_tileset_colors(9, 0x30);
    load_tileset_colors(8, 0xF);
    load_tile_colors(adv_tile_colors, 0x2F);
}
