/* FUNC 0x3D5DC 0x6C */
extern void fill_word_block(void *, int, int);
extern int layer_priority;
extern int layer_2_requested;
extern int TILE_COLORS[];
extern char layer_2[];
extern char TILE_RAM[];

/* Gets the tile layers ready for a picture that fills the screen. */
void tilemap_show_crom_picture(void)
{
    layer_priority = 0xF00;
    fill_word_block(layer_2, 0x800, 0);
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
    layer_2_requested = 1;
}
