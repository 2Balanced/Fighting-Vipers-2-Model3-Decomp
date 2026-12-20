/* FUNC 0x3B500 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_F10FC000[];

void F_3B500(void)
{
    fill_word_block_bswap(D_F10FC000, 0x800, 0x200020);
}
