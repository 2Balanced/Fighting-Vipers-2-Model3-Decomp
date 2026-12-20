/* FUNC 0x3B534 0x34 */
extern void fill_word_block_bswap(void *, int, int);
extern char D_3111CC[];

void F_3B534(void)
{
    fill_word_block_bswap(D_3111CC, 0x800, 0x200020);
}
