/* FUNC 0x3D744 0x40 */
extern int load_tileset_colors(int, int);

/* Loads the colours for the end of the game. */
void load_over_colors(void)
{
    load_tileset_colors(7, 0x14);
    load_tileset_colors(0x55, 0x2C);
    load_tileset_colors(0x40, 0x17);
}
