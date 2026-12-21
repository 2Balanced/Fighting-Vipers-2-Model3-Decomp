/* FUNC 0x3B6B4 0x30 */
extern char TILE_MASKS[];
extern void fill_word_block_bswap(char *, int, int);

/* Fills the table at 0xF10F7000 with ones. */
void tilemap_fill_masks(void)
{
    fill_word_block_bswap(TILE_MASKS, 0x400, -1);
}
