/* FUNC 0x3B448 0x50 */
extern char D_F1000000[];
extern void fill_word_block_bswap(char *, int, int);
extern void load_tileset_at(int, int);
extern void F_3CD98(void);

void F_3B448(void)
{
    fill_word_block_bswap(D_F1000000, 0x3D800, 0);
    load_tileset_at(0, 0);
    load_tileset_at(0x12, 0x32);
    F_3CD98();
}
