/* FUNC 0x3B498 0x34 */
/* fill_word_block returns nothing: declared int, the call is scheduled differently. */
extern short D_30EDCC[];
extern void fill_word_block(void *, int, int);

void F_3B498(void)
{
    fill_word_block(D_30EDCC, 0x800, 0x200020);
}
