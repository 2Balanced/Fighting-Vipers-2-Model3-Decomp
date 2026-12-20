/* FUNC 0x3D5DC 0x6C */
extern void fill_word_block(void *, int, int);
extern int D_274654;
extern int D_274640;
extern int D_F110003C;
extern char D_3111CC[];
extern char D_F1000000[];

/* Gets the tile layers ready for a picture that fills the screen. */
void tilemap_show_crom_picture(void)
{
    D_274654 = 0xF00;
    fill_word_block(D_3111CC, 0x800, 0);
    fill_word_block(D_F1000000, 0x10, 0xF0F0F0F);
    D_F110003C = 0;
    D_274640 = 1;
}
