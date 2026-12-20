/* FUNC 0x3D3DC 0x5C */
extern void load_tileset_colors(int, int);
extern void load_tile_colors(void *, int);
extern char D_274414[];

void F_3D3DC(void)
{
    load_tileset_colors(0x43, 0x2E);
    load_tileset_colors(0x59, 0x2F);
    load_tileset_colors(9, 0x30);
    load_tileset_colors(8, 0xF);
    load_tile_colors(D_274414, 0x2F);
}
