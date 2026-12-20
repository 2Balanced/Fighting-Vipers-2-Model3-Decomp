/* FUNC 0x3D7FC 0x34 */
extern void copy_word_block_bswap(void *, void *, int);
extern char D_F10FC000[];
extern char D_3111CC[];

void F_3D7FC(void)
{
    copy_word_block_bswap(D_F10FC000, D_3111CC, 0x800);
}
