/* FUNC 0x3B500 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char TILE_LAYER_2[];

/* Fills layer 2 with spaces. */
void clear_layer_2(void)
{
    fill_word_block_bswap(TILE_LAYER_2, 0x800, 0x200020);
}
