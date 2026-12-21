/* FUNC 0x3CFC0 0x11C */
extern void load_tileset_colors(int, int);
extern void load_tile_colors(char *, int);
extern unsigned char country;
extern char adv_tile_colors[];

/* Loads the colours of the attract mode. */
void load_adv_colors(void)
{
    int v;

    load_tileset_colors(0x1D, 1);
    load_tileset_colors(0x57, 3);
    load_tileset_colors(0x14, 4);
    load_tileset_colors(0x1B, 7);
    load_tileset_colors(0x1E, 0xE);
    load_tileset_colors(0x1F, 0x12);
    load_tileset_colors(0x52, 0x13);
    load_tileset_colors(0x53, 0x14);
    load_tileset_colors(0x3F, 0x15);
    load_tileset_colors(0x41, 8);
    if (country == 0) {
        load_tileset_colors(0x51, 0x1D);
        v = 0x42;
    } else {
        load_tileset_colors(0x50, 0x1D);
        v = 0x4E;
    }
    load_tileset_colors(v, 0x20);
    load_tileset_colors(0x49, 0x25);
    load_tileset_colors(0x47, 0x26);
    load_tileset_colors(0xD, 0x2E);
    load_tileset_colors(0x59, 0x2F);
    load_tileset_colors(0x9, 0x30);
    load_tile_colors(adv_tile_colors, 0x2F);
}
