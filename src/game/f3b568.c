/* FUNC 0x3B568 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_F10FE000[];

/* Fills layer 3 with spaces. */
void clear_layer_3(void)
{
    fill_word_block_bswap(D_F10FE000, 0x800, 0x200020);
}
