/* FUNC 0x3B568 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_F10FE000[];

void F_3B568(void)
{
    fill_word_block_bswap(D_F10FE000, 0x800, 0x200020);
}
