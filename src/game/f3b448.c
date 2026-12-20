/* FUNC 0x3B448 0x50 */
extern char D_F1000000[];
extern void fill_word_block_bswap(char *, int, int);
extern void load_tileset_at(int, int);
extern void load_tiles_adv(void);

/* Clears the tile memory and loads the font and the tile sets of the attract mode. */
void tilemap_load_tiles(void)
{
    fill_word_block_bswap(D_F1000000, 0x3D800, 0);
    load_tileset_at(0, 0);
    load_tileset_at(0x12, 0x32);
    load_tiles_adv();
}
