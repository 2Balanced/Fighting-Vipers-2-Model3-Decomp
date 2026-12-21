/* FUNC 0x3D5DC 0x6C */
extern void fill_word_block(void *, int, int);
extern int D_274654;
extern int D_274640;
extern int TILE_COLORS[];
extern char layer_2[];
extern char TILE_RAM[];

/* Gets the tile layers ready for a picture that fills the screen. */
void tilemap_show_crom_picture(void)
{
    D_274654 = 0xF00;
    fill_word_block(layer_2, 0x800, 0);
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
    D_274640 = 1;
}
