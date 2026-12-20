/* FUNC 0x3B85C 0x74 */
/* DATA 0x274688 */
extern void fill_word_block(int *, int, int);
extern void copy_word_block_bswap(int, int *, int);

extern int D_30E94C[];
extern int D_30E14C[];
extern int D_310DCC[];
extern int D_30E54C[];

/* The line scrolls of the four tile layers in memory, 256 words each. */
int *D_274688[] = {D_30E94C, D_30E14C, D_310DCC, D_30E54C};
/* Where they lie in the tile memory. */
int D_274698[] = {0xF10F6000, 0xF10F6400, 0xF10F6800, 0xF10F6C00};

/* Resets the line scroll of layer i, in memory and in the tile chip. */
void layer_reset_line_scroll(int i)
{
    fill_word_block(D_274688[i], 0x100, 0x80008000);
    copy_word_block_bswap(D_274698[i], D_274688[i], 0x100);
}
