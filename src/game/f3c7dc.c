/* FUNC 0x3C7DC 0x130 */
extern void load_tileset_colors(int, int);

/* Loads the colours of the status display. */
void load_fight_colors(void)
{
    load_tileset_colors(0x45, 1);
    load_tileset_colors(0x46, 3);
    load_tileset_colors(0xe, 5);
    load_tileset_colors(0xf, 6);
    load_tileset_colors(3, 7);
    load_tileset_colors(0x4f, 8);
    load_tileset_colors(6, 0xb);
    load_tileset_colors(8, 0xf);
    load_tileset_colors(0xa, 0x12);
    load_tileset_colors(0xb, 0x14);
    load_tileset_colors(0xc, 0x15);
    load_tileset_colors(0x10, 0x16);
    load_tileset_colors(0x13, 0x17);
    load_tileset_colors(0xd, 0x19);
    load_tileset_colors(0x20, 0x1a);
    load_tileset_colors(0x16, 0x1b);
    load_tileset_colors(0x17, 0x22);
    load_tileset_colors(0x3b, 0x28);
    load_tileset_colors(0x3c, 0x29);
    load_tileset_colors(0x3d, 0x2a);
    load_tileset_colors(0x3e, 0x2b);
    load_tileset_colors(0x1a, 0x2c);
    load_tileset_colors(0x43, 0x2e);
}
