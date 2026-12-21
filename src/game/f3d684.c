/* FUNC 0x3D684 0x40 */
extern void fill_word_block(void *, int, int);
extern char TILE_RAM[];
extern int TILE_COLORS[];

/* Fills the first tile with colour 15. */
void tilemap_set_tile_0_filled(void)
{
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
}
