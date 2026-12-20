/* FUNC 0x3D304 0x40 */
extern void load_tileset_colors(int, int);

/* Loads the colours of the tiles that SUPER K.O. shows with the move. */
void load_super_ko_colors(void)
{
    load_tileset_colors(0x1a, 0x2c);
    load_tileset_colors(0x1c, 0x2e);
    load_tileset_colors(0x4a, 0xf);
}
