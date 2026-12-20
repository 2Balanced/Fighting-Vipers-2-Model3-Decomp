/* FUNC 0x6E80C 0x20 */
extern void coin_settings_save(void);

/* EXIT: leaves the page COIN ASSIGNMENTS. */
void close_coin_settings(void)
{
    coin_settings_save();
}
