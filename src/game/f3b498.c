/* FUNC 0x3B498 0x34 */
/* fill_word_block returns nothing: declared int, the call is scheduled differently. */
extern short text_layer[];
extern void fill_word_block(void *, int, int);

/* Fills the text layer with spaces. */
void clear_text_layer(void)
{
    fill_word_block(text_layer, 0x800, 0x200020);
}
