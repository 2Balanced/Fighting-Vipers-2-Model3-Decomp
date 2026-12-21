/* FUNC 0x3CD98 0x11C */
extern void load_tileset_at(int, int);
extern void load_tile_colors(char *, int);
extern unsigned char country;
extern char adv_tile_colors[];

/* Loads the tile sets of the attract mode, tiles and colours. */
void load_tiles_adv(void)
{
    int v;

    load_tileset_at(0x1D, 1);
    load_tileset_at(0x57, 3);
    load_tileset_at(0x14, 4);
    load_tileset_at(0x1B, 7);
    load_tileset_at(0x1E, 0xE);
    load_tileset_at(0x1F, 0x12);
    load_tileset_at(0x52, 0x13);
    load_tileset_at(0x53, 0x14);
    load_tileset_at(0x3F, 0x15);
    load_tileset_at(0x41, 8);
    if (country == 0) {
        load_tileset_at(0x51, 0x1D);
        v = 0x42;
    } else {
        load_tileset_at(0x50, 0x1D);
        v = 0x4E;
    }
    load_tileset_at(v, 0x20);
    load_tileset_at(0x49, 0x25);
    load_tileset_at(0x47, 0x26);
    load_tileset_at(0xD, 0x2E);
    load_tileset_at(0x59, 0x2F);
    load_tileset_at(0x9, 0x30);
    load_tile_colors(adv_tile_colors, 0x2F);
}
