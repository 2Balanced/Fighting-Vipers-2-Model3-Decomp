/* FUNC 0x3B6B4 0x30 */
extern char D_F10F7000[];
extern void fill_word_block_bswap(char *, int, int);

void F_3B6B4(void)
{
    fill_word_block_bswap(D_F10F7000, 0x400, -1);
}
