/* FUNC 0x61264 0x6C */
extern int mode_timer;
extern unsigned char country;
extern char tiles_survival_page_jp[], tiles_survival_page_en[];
extern void clear_text_layer(void);
extern int draw_tiles();

/* Draws the page that explains the survival mode, in Japanese or in English. Written as two calls:
   the jump optimizer merges their identical tails into one, leaving each address built straight
   into r3 (a ?: or a local builds the high half in r9). */
void draw_survival_page(void)
{
    if (mode_timer == 0x800) {
        clear_text_layer();
        if (country == 0)
            draw_tiles(tiles_survival_page_jp, 0x1d, 8, 0xa, 0);
        else
            draw_tiles(tiles_survival_page_en, 0x1d, 8, 0xa, 0);
    }
}
