/* FUNC 0x3CEB4 0x10C */
extern void load_tileset_tiles(int, int);
extern unsigned char D_120557;

/* Loads the tiles of the attract mode. */
void load_adv_tiles(void)
{
    int v;

    load_tileset_tiles(0x1d, 1);
    load_tileset_tiles(0x57, 3);
    load_tileset_tiles(0x14, 4);
    load_tileset_tiles(0x1b, 7);
    load_tileset_tiles(0x1e, 0xe);
    load_tileset_tiles(0x1f, 0x12);
    load_tileset_tiles(0x52, 0x13);
    load_tileset_tiles(0x53, 0x14);
    load_tileset_tiles(0x3f, 0x15);
    load_tileset_tiles(0x41, 8);
    if (D_120557 == 0) {
        load_tileset_tiles(0x51, 0x1d);
        v = 0x42;
    } else {
        load_tileset_tiles(0x50, 0x1d);
        v = 0x4e;
    }
    load_tileset_tiles(v, 0x20);
    load_tileset_tiles(0x49, 0x25);
    load_tileset_tiles(0x47, 0x26);
    load_tileset_tiles(0xd, 0x2e);
    load_tileset_tiles(0x59, 0x2f);
    load_tileset_tiles(9, 0x30);
}
