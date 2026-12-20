/* FUNC 0x3B658 0x5C */
extern void clear_text_layer(void);
extern void clear_layer_1(void);
extern void fill_word_block_bswap(char *, int, int);
extern void clear_layer_2(void);
extern void clear_layer_3(void);
extern char D_F10F8000[];
extern char D_F10FC000[];

/* Clears all four layers in the tile chip, and the text layer in memory. The copy of layer 2 in memory
   stays. */
void clear_screen(void)
{
    clear_text_layer();
    clear_layer_1();
    fill_word_block_bswap(&D_F10F8000, 0x800, 0x200020);
    fill_word_block_bswap(&D_F10FC000, 0x800, 0x200020);
    clear_layer_2();
    clear_layer_3();
}
