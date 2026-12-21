/* FUNC 0x3D648 0x3C */
extern void fill_word_block(void *, int, int);
extern char TILE_RAM[];
extern int TILE_COLORS[];

/* Makes the first tile empty again. */
void tilemap_set_tile_0_empty(void)
{
    fill_word_block(TILE_RAM, 0x10, 0);
    TILE_COLORS[15] = 0;
}
