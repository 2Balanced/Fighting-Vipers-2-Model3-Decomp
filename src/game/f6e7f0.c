/* FUNC 0x6E7F0 0x1C */
extern unsigned char coin_manual_page, coin_menu_cursor;

/* MANUAL SETTING: opens the second page. */
void open_manual_setting(void)
{
    coin_manual_page = 1;
    coin_menu_cursor = 4;
}
