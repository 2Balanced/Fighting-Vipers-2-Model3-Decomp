/* FUNC 0x6DD74 0xB4 */
extern unsigned char coin_setting_no, bonus_adder_man, coin_manual_page, credit_to_continue, D_580D79;
extern unsigned char credit_to_start, bonus_adder, chute_type, chute2_coin_rate_man, coin_credit_pair;
extern unsigned char D_580D7F, chute1_coin_rate_man, coin_menu_cursor, coin_to_credit_man;
extern char D_120520[];

/* Takes the coin settings out of the saved options. */
void coin_settings_load(void)
{
    coin_menu_cursor = 4;
    chute_type = D_120520[4];
    coin_credit_pair = D_120520[9];
    credit_to_start = D_120520[5];
    credit_to_continue = D_120520[7];
    coin_manual_page = D_120520[0xA];
    coin_setting_no = D_120520[0xB];
    D_580D79 = D_120520[0xD];
    D_580D7F = D_120520[0xE];
    bonus_adder = D_120520[0xF];
    coin_to_credit_man = D_120520[0x10];
    chute1_coin_rate_man = D_120520[0x11];
    chute2_coin_rate_man = D_120520[0x12];
    bonus_adder_man = D_120520[0x13];
}
