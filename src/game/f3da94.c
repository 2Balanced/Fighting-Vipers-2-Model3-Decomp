/* FUNC 0x3DA94 0xB8 */
extern void load_tileset_colors(int, int);

/* Loads the colours of the film. */
void load_demo_colors(void)
{
    load_tileset_colors(0x21, 0xA);
    load_tileset_colors(0x23, 0xB);
    load_tileset_colors(0x26, 0xC);
    load_tileset_colors(0x27, 0xD);
    load_tileset_colors(0x29, 0xE);
    load_tileset_colors(0x2B, 0xF);
    load_tileset_colors(0x2D, 0x10);
    load_tileset_colors(0x2F, 0x11);
    load_tileset_colors(0x31, 0x12);
    load_tileset_colors(0x33, 0x13);
    load_tileset_colors(0x35, 0x14);
    load_tileset_colors(0x37, 0x15);
    load_tileset_colors(0x4C, 0x16);
}
