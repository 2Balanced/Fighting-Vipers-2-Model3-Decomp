/* FUNC 0x3D584 0x58 */
extern void load_tileset_colors(int, int);

/* Loads the colours of the ending. Nothing calls it. */
void load_ending_colors(void)
{
    load_tileset_colors(0x20, 2);
    load_tileset_colors(0x16, 3);
    load_tileset_colors(0x17, 0xa);
    load_tileset_colors(0x54, 0xf);
    load_tileset_colors(0x4c, 0x13);
}
