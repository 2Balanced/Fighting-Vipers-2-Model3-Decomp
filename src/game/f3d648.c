/* FUNC 0x3D648 0x3C */
extern void fill_word_block(void *, int, int);
extern char D_F1000000[];
extern int D_F110003C;

/* Makes the first tile empty again. */
void tilemap_set_tile_0_empty(void)
{
    fill_word_block(D_F1000000, 0x10, 0);
    D_F110003C = 0;
}
