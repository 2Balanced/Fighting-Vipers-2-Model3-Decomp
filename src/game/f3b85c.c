/* FUNC 0x3B85C 0x74 */
/* DATA 0x274688 */
extern void fill_word_block(int *, int, int);
extern void copy_word_block_bswap(int, int *, int);

extern int layer_0_scroll[];
extern int layer_1_scroll[];
extern int layer_2_scroll[];
extern int layer_3_scroll[];

/* The line scrolls of the four tile layers in memory, 256 words each. */
int *layer_scrolls[] = {layer_0_scroll, layer_1_scroll, layer_2_scroll, layer_3_scroll};
/* Where they lie in the tile memory. */
int layer_scroll_places[] = {0xF10F6000, 0xF10F6400, 0xF10F6800, 0xF10F6C00};

/* Resets the line scroll of layer i, in memory and in the tile chip. */
void layer_reset_line_scroll(int i)
{
    fill_word_block(layer_scrolls[i], 0x100, 0x80008000);
    copy_word_block_bswap(layer_scroll_places[i], layer_scrolls[i], 0x100);
}
