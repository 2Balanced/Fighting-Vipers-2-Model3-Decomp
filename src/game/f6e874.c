/* FUNC 0x6E874 0x1C */
extern unsigned char coin_manual_page, coin_menu_cursor;

/* EXIT of the second page: back to the first one. */
void close_manual_setting(void)
{
    coin_manual_page = 0;
    coin_menu_cursor = 3;
}
