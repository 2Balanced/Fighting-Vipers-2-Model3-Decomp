/* FUNC 0x6DF30 0x1B8 */
extern unsigned char coin_manual_page, chute_type;
extern signed char coin_menu_cursor;
extern int buttons_pressed;
extern void (*coin_page_routines[])(int, int);
extern void (*manual_page_routines[])(int, int);
extern int coin_page_values[], manual_page_values[];
extern void draw_coin_settings(void);

/* The page COIN ASSIGNMENTS: the cursor, and what the buttons change. */
void coin_settings_input(void)
{
    int r = 0;
    int n;
    int w;

    if (coin_manual_page == 0) {
        n = 5;
        n--;
    } else {
        n = 5;
        n--;
    }
    w = buttons_pressed;
    if (w & 0x202000) {
        if (--coin_menu_cursor < 0)
            coin_menu_cursor = n;
        if (coin_menu_cursor == 3 && coin_manual_page == 1 && chute_type == 1)
            coin_menu_cursor--;
    } else if (w & 0x80101008) {
        if (++coin_menu_cursor > n)
            coin_menu_cursor = 0;
        if (coin_menu_cursor == 3 && coin_manual_page == 1 && chute_type == 1)
            coin_menu_cursor++;
    } else if (w & 0x40424204) {
        r = 1;
    } else if (w & 0x818100) {
        r = -1;
    }
    if (r != 0) {
        if (coin_manual_page == 0)
            coin_page_routines[coin_menu_cursor](r, coin_page_values[coin_menu_cursor]);
        else
            manual_page_routines[coin_menu_cursor](r, manual_page_values[coin_menu_cursor]);
    }
    draw_coin_settings();
}
