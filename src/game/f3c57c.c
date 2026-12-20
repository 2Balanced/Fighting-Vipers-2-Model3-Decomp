/* FUNC 0x3C57C 0x130 */
extern void load_tileset_at(int, int);

/* Loads the tile sets of the status display, tiles and colours. Nothing calls it. */
void load_tiles_fight(void)
{
    load_tileset_at(0x45, 1);
    load_tileset_at(0x46, 3);
    load_tileset_at(0xe, 5);
    load_tileset_at(0xf, 6);
    load_tileset_at(3, 7);
    load_tileset_at(0x4f, 8);
    load_tileset_at(6, 0xb);
    load_tileset_at(8, 0xf);
    load_tileset_at(0xa, 0x12);
    load_tileset_at(0xb, 0x14);
    load_tileset_at(0xc, 0x15);
    load_tileset_at(0x10, 0x16);
    load_tileset_at(0x13, 0x17);
    load_tileset_at(0xd, 0x19);
    load_tileset_at(0x20, 0x1a);
    load_tileset_at(0x16, 0x1b);
    load_tileset_at(0x17, 0x22);
    load_tileset_at(0x3b, 0x28);
    load_tileset_at(0x3c, 0x29);
    load_tileset_at(0x3d, 0x2a);
    load_tileset_at(0x3e, 0x2b);
    load_tileset_at(0x1a, 0x2c);
    load_tileset_at(0x43, 0x2e);
}
