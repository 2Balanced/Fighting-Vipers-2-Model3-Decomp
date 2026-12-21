/* FUNC 0x6D95C 0xE4 */
/* RODATA 0xB2D30 */
extern void clear_text_layer(void);
extern void draw_tiles();
extern void draw_text(char *, short *, int, int, int, int);
extern char tiles_crt_colors[], tiles_crt_grid[];
extern short text_layer[];
extern unsigned char test_page_cursor, sub_mode_request;
extern int irq_buttons_pressed;

/* The page C.R.T. TEST: colours first, then the grid. */
void draw_crt_test(void)
{
    clear_text_layer();
    switch (test_page_cursor) {
    case 0:
        draw_tiles(tiles_crt_colors, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO NEXT", text_layer, 0x12, 0x2d, 0, 0);
        break;
    case 1:
        draw_tiles(tiles_crt_grid, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO EXIT", text_layer, 0x12, 0x2d, 0, 0);
        break;
    case 2:
    default:
        sub_mode_request = 0;
    }
    if (irq_buttons_pressed & 0x80010104)
        test_page_cursor++;
}
