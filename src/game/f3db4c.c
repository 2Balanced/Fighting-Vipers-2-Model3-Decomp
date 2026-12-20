/* FUNC 0x3DB4C 0xA0 */
extern void load_tileset_at(int, int);
extern unsigned char D_120557;

/* Loads the tiles and colours of the rankings and of the pages that explain. Nothing calls it. */
void load_tiles_adv_pages(void)
{
    load_tileset_at(0x1e, 0xe);
    load_tileset_at(0x1f, 0x12);
    load_tileset_at(0x52, 0x13);
    load_tileset_at(0x53, 0x14);
    load_tileset_at(0x3f, 0x15);
    if (D_120557 == 0) {
        load_tileset_at(0x51, 0x1d);
        load_tileset_at(0x42, 0x20);
    } else {
        load_tileset_at(0x50, 0x1d);
        load_tileset_at(0x4e, 0x20);
    }
    load_tileset_at(0x49, 0x25);
}
