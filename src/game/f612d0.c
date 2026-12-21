/* FUNC 0x612D0 0x168 */
extern int D_274634, mode_timer;
extern unsigned char D_120557;
extern unsigned short D_151200[], D_151784[], D_151BE8[], D_15204C[], D_1524B0[];
extern unsigned short D_22BFEC[], D_22C5B0[], D_22CA14[], D_22CE78[], D_22D2DC[];
extern void clear_text_layer(void), draw_super_ko_discs(void);
extern void draw_tiles();

/* The page that explains the super K.O. */
void draw_super_ko_page(void)
{
    D_274634 = 1;
    switch (mode_timer) {
    case 0x800:
        clear_text_layer();
        if (D_120557 == 0) {
            draw_tiles(D_151200, 0x20, 9, 8, 0);
            draw_tiles(D_151784, 0x20, 0xB, 0x18, 0);
        } else {
            draw_tiles(D_22BFEC, 0x20, 8, 8, 0);
            draw_tiles(D_22C5B0, 0x20, 0xB, 0x18, 0);
        }
        break;
    case 0x600:
        if (D_120557 == 0)
            draw_tiles(D_151BE8, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(D_22CA14, 0x20, 0xB, 0x18, 0);
        break;
    case 0x400:
        if (D_120557 == 0)
            draw_tiles(D_15204C, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(D_22CE78, 0x20, 0xB, 0x18, 0);
        break;
    case 0x200:
        if (D_120557 == 0)
            draw_tiles(D_1524B0, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(D_22D2DC, 0x20, 0xB, 0x18, 0);
        break;
    }
    if (mode_timer > 0x400 && mode_timer < 0x600)
        draw_super_ko_discs();
}
