/* FUNC 0x3DBEC 0xA0 */
extern void load_tileset_tiles(int, int);
extern unsigned char D_120557;

/* Loads the tiles of the rankings and of the pages that explain. */
void load_adv_page_tiles(void)
{
    load_tileset_tiles(0x1E, 0xE);
    load_tileset_tiles(0x1F, 0x12);
    load_tileset_tiles(0x52, 0x13);
    load_tileset_tiles(0x53, 0x14);
    load_tileset_tiles(0x3F, 0x15);
    if (D_120557 == 0) {
        load_tileset_tiles(0x51, 0x1D);
        load_tileset_tiles(0x42, 0x20);
    } else {
        load_tileset_tiles(0x50, 0x1D);
        load_tileset_tiles(0x4E, 0x20);
    }
    load_tileset_tiles(0x49, 0x25);
}
