/* FUNC 0x3D7FC 0x34 */
extern void copy_word_block_bswap(void *, void *, int);
extern char TILE_LAYER_2[];
extern char layer_2[];

/* Sends layer 2 to the tile chip. */
void send_layer_2(void)
{
    copy_word_block_bswap(TILE_LAYER_2, layer_2, 0x800);
}
