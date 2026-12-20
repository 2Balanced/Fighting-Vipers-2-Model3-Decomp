/* FUNC 0x3B308 0x138 */
/* DATA 0x27463C */
extern void init_tile_map_regs(void);
extern void copy_word_block_bswap(char *, char *, int);
extern void send_mode_colors(void);
extern void send_fight_tiles(void);

extern int D_274640, D_274634, D_274638;
extern char D_F10F8000[], D_30EDCC[], D_F10FC000[], D_3111CC[];
extern char D_F10F6000[], D_30E94C[], D_F10F6400[], D_30E14C[];
extern char D_F10F6800[], D_310DCC[], D_F10F6C00[], D_30E54C[];

int D_27463C = 0;

/* Sends the text and the layers that have changed to the tile chip, in the gap between two
   frames. */
void tilemap_send(void)
{
    init_tile_map_regs();
    if (D_274640 == 0)
        copy_word_block_bswap(D_F10F8000, D_30EDCC, 0x800);
    else {
        copy_word_block_bswap(D_F10FC000, D_3111CC, 0x800);
        D_274640 = 0;
    }
    if (D_27463C & 1)
        copy_word_block_bswap(D_F10F6000, D_30E94C, 0x100);
    if (D_27463C & 2)
        copy_word_block_bswap(D_F10F6400, D_30E14C, 0x100);
    if (D_27463C & 4)
        copy_word_block_bswap(D_F10F6800, D_310DCC, 0x100);
    if (D_27463C & 8)
        copy_word_block_bswap(D_F10F6C00, D_30E54C, 0x100);
    if (D_274634 != 0)
        send_mode_colors();
    if (D_274638 != 0) {
        send_fight_tiles();
        D_274638 = 0;
    }
}
