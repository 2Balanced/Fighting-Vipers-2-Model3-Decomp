/* FUNC 0x3B534 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_3111CC[];

/* Fills the copy of layer 2 in memory with spaces. */
void clear_layer_2_copy(void)
{
    fill_word_block_bswap(D_3111CC, 0x800, 0x200020);
}
