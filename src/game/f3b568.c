/* FUNC 0x3B568 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char TILE_LAYER_3[];

/* Fills layer 3 with spaces. */
void clear_layer_3(void)
{
    fill_word_block_bswap(TILE_LAYER_3, 0x800, 0x200020);
}
