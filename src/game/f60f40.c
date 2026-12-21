/* FUNC 0x60F40 0x130 */
/* RODATA 0xB17D0 */
extern unsigned char survival_kanou, ranking_kind, ranking_page;
extern int mode_timer, ranking_page_frame;
extern void clear_text_layer(void);

/* The pages of the rankings in the order they are shown, 320 frames each, when the option SURVIVAL
   MODE is off. */
const unsigned char ranking_pages[] = {0, 1, 2, 3, 4, 5, 9, 10, 11, 0, 0, 0};
/* The same with the pages of the survival mode, 6 to 8. */
const unsigned char ranking_pages_survival[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};

/* The next page of the rankings every 320 frames. */
void ranking_next_page(void)
{
    if (survival_kanou != 0) {
        if (mode_timer > 0xDC0) {
            ranking_page = 0;
            ranking_page_frame = 0x140;
        } else {
            if (ranking_page_frame == 0x140) {
                clear_text_layer();
                ranking_page_frame = 0;
                ranking_page++;
            }
            ranking_page_frame++;
        }
        ranking_kind = ranking_pages_survival[ranking_page];
    } else {
        if (mode_timer > 0xA00) {
            ranking_page = 0;
            ranking_page_frame = 0x140;
        } else {
            if (ranking_page_frame == 0x140) {
                clear_text_layer();
                ranking_page_frame = 0;
                ranking_page++;
            }
            ranking_page_frame++;
        }
        ranking_kind = ranking_pages[ranking_page];
    }
}
