/* FUNC 0x6D95C 0xE4 */
/* RODATA 0xB2D30 */
extern void clear_text_layer(void);
extern void draw_tiles();
extern void draw_text(char *, short *, int, int, int, int);
extern char D_1B4388[], D_1B5ACC[];
extern short D_30EDCC[];
extern unsigned char D_581688, D_58FD9B;
extern int D_580EB4;

/* The page C.R.T. TEST: colours first, then the grid. */
void draw_crt_test(void)
{
    clear_text_layer();
    switch (D_581688) {
    case 0:
        draw_tiles(D_1B4388, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO NEXT", D_30EDCC, 0x12, 0x2d, 0, 0);
        break;
    case 1:
        draw_tiles(D_1B5ACC, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO EXIT", D_30EDCC, 0x12, 0x2d, 0, 0);
        break;
    case 2:
    default:
        D_58FD9B = 0;
    }
    if (D_580EB4 & 0x80010104)
        D_581688++;
}
