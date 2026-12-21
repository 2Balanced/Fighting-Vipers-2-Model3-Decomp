/* FUNC 0x3B4CC 0x34 */
extern void fill_word_block(void *, int, int);
extern char TILE_LAYER_1[];

/* Fills layer 1 with spaces. */
void clear_layer_1(void)
{
    fill_word_block(TILE_LAYER_1, 0x800, 0x200020);
}
