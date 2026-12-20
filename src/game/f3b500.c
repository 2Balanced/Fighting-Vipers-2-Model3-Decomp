/* FUNC 0x3B500 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_F10FC000[];

/* Fills layer 2 with spaces. */
void clear_layer_2(void)
{
    fill_word_block_bswap(D_F10FC000, 0x800, 0x200020);
}
