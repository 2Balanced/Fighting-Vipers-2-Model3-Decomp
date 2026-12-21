/* FUNC 0x612D0 0x168 */
extern int tile_colors_requested, mode_timer;
extern unsigned char country;
extern unsigned short tiles_sko_title_jp[], tiles_sko_text_1_jp[], tiles_sko_text_2_jp[],
    tiles_sko_text_3_jp[], tiles_sko_text_4_jp[];
extern unsigned short tiles_sko_title_en[], tiles_sko_text_1_en[], tiles_sko_text_2_en[],
    tiles_sko_text_3_en[], tiles_sko_text_4_en[];
extern void clear_text_layer(void), draw_super_ko_discs(void);
extern void draw_tiles();

/* The page that explains the super K.O. */
void draw_super_ko_page(void)
{
    tile_colors_requested = 1;
    switch (mode_timer) {
    case 0x800:
        clear_text_layer();
        if (country == 0) {
            draw_tiles(tiles_sko_title_jp, 0x20, 9, 8, 0);
            draw_tiles(tiles_sko_text_1_jp, 0x20, 0xB, 0x18, 0);
        } else {
            draw_tiles(tiles_sko_title_en, 0x20, 8, 8, 0);
            draw_tiles(tiles_sko_text_1_en, 0x20, 0xB, 0x18, 0);
        }
        break;
    case 0x600:
        if (country == 0)
            draw_tiles(tiles_sko_text_2_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_2_en, 0x20, 0xB, 0x18, 0);
        break;
    case 0x400:
        if (country == 0)
            draw_tiles(tiles_sko_text_3_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_3_en, 0x20, 0xB, 0x18, 0);
        break;
    case 0x200:
        if (country == 0)
            draw_tiles(tiles_sko_text_4_jp, 0x20, 0xB, 0x18, 0);
        else
            draw_tiles(tiles_sko_text_4_en, 0x20, 0xB, 0x18, 0);
        break;
    }
    if (mode_timer > 0x400 && mode_timer < 0x600)
        draw_super_ko_discs();
}
