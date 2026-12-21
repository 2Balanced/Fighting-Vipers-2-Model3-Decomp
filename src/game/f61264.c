/* FUNC 0x61264 0x6C */
extern int mode_timer;
extern unsigned char D_120557;
extern char D_24D248[], D_242AA8[];
extern void clear_text_layer(void);
extern int draw_tiles();

/* Draws the page that explains the survival mode, in Japanese or in English. Written as two calls:
   the jump optimizer merges their identical tails into one, leaving each address built straight
   into r3 (a ?: or a local builds the high half in r9). */
void draw_survival_page(void)
{
    if (mode_timer == 0x800) {
        clear_text_layer();
        if (D_120557 == 0)
            draw_tiles(D_24D248, 0x1d, 8, 0xa, 0);
        else
            draw_tiles(D_242AA8, 0x1d, 8, 0xa, 0);
    }
}
