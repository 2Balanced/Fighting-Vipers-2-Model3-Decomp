/* FUNC 0x61070 0x1F4 */
extern unsigned char ranking_kind;
extern unsigned short tiles_survival_title[];
extern void clear_text_layer(void), ranking_next_page(void);
extern void draw_picture(int, int, int, int);
extern void draw_tiles();
extern void draw_time_ranking(int), draw_best_times(int), draw_victory_streaks(int),
    draw_survival_records(int);

/* Draws the page of the rankings. */
void draw_rankings(void)
{
    clear_text_layer();
    ranking_next_page();
    switch (ranking_kind) {
    case 0:
        break;
    case 1:
        draw_picture(0xA3, 0xC, 0, 0);
        draw_time_ranking(0);
        break;
    case 2:
        draw_picture(0xA3, 0xC, 0, 0);
        draw_time_ranking(1);
        break;
    case 3:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(0);
        break;
    case 4:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(1);
        break;
    case 5:
        draw_picture(0xA2, 0xC, 0, 0);
        draw_best_times(2);
        break;
    case 9:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(0);
        break;
    case 10:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(1);
        break;
    case 11:
        draw_picture(0xA4, 0xC, 0, 0);
        draw_victory_streaks(2);
        break;
    case 6:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(0);
        break;
    case 7:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(1);
        break;
    case 8:
        draw_tiles(tiles_survival_title, 0x13, 0xC, 0);
        draw_survival_records(2);
        break;
    }
}
