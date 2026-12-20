/* FUNC 0x3C6AC 0x130 */
extern void load_tileset_tiles(int, int);

/* Loads the tiles of the status display. */
void load_fight_tiles(void)
{
    load_tileset_tiles(0x45, 1);
    load_tileset_tiles(0x46, 3);
    load_tileset_tiles(0xE, 5);
    load_tileset_tiles(0xF, 6);
    load_tileset_tiles(3, 7);
    load_tileset_tiles(0x4F, 8);
    load_tileset_tiles(6, 0xB);
    load_tileset_tiles(8, 0xF);
    load_tileset_tiles(0xA, 0x12);
    load_tileset_tiles(0xB, 0x14);
    load_tileset_tiles(0xC, 0x15);
    load_tileset_tiles(0x10, 0x16);
    load_tileset_tiles(0x13, 0x17);
    load_tileset_tiles(0xD, 0x19);
    load_tileset_tiles(0x20, 0x1A);
    load_tileset_tiles(0x16, 0x1B);
    load_tileset_tiles(0x17, 0x22);
    load_tileset_tiles(0x3B, 0x28);
    load_tileset_tiles(0x3C, 0x29);
    load_tileset_tiles(0x3D, 0x2A);
    load_tileset_tiles(0x3E, 0x2B);
    load_tileset_tiles(0x1A, 0x2C);
    load_tileset_tiles(0x43, 0x2E);
}
