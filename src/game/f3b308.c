/* FUNC 0x3B308 0x138 */
/* DATA 0x27463C */
extern void init_tile_map_regs(void);
extern void copy_word_block_bswap(char *, char *, int);
extern void send_mode_colors(void);
extern void send_fight_tiles(void);

extern int D_274640, D_274634, D_274638;
extern char TILE_LAYER_0[], text_layer[], TILE_LAYER_2[], layer_2[];
extern char TILE_SCROLL_0[], layer_0_scroll[], TILE_SCROLL_1[], layer_1_scroll[];
extern char TILE_SCROLL_2[], layer_2_scroll[], TILE_SCROLL_3[], layer_3_scroll[];

int D_27463C = 0;

/* Sends the text and the layers that have changed to the tile chip, in the gap between two
   frames. */
void tilemap_send(void)
{
    init_tile_map_regs();
    if (D_274640 == 0)
        copy_word_block_bswap(TILE_LAYER_0, text_layer, 0x800);
    else {
        copy_word_block_bswap(TILE_LAYER_2, layer_2, 0x800);
        D_274640 = 0;
    }
    if (D_27463C & 1)
        copy_word_block_bswap(TILE_SCROLL_0, layer_0_scroll, 0x100);
    if (D_27463C & 2)
        copy_word_block_bswap(TILE_SCROLL_1, layer_1_scroll, 0x100);
    if (D_27463C & 4)
        copy_word_block_bswap(TILE_SCROLL_2, layer_2_scroll, 0x100);
    if (D_27463C & 8)
        copy_word_block_bswap(TILE_SCROLL_3, layer_3_scroll, 0x100);
    if (D_274634 != 0)
        send_mode_colors();
    if (D_274638 != 0) {
        send_fight_tiles();
        D_274638 = 0;
    }
}
