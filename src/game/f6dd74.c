/* FUNC 0x6DD74 0xB4 */
extern unsigned char coin_setting_no, bonus_adder_man, coin_manual_page, credit_to_continue, D_580D79;
extern unsigned char credit_to_start, bonus_adder, chute_type, chute2_coin_rate_man, coin_credit_pair;
extern unsigned char D_580D7F, chute1_coin_rate_man, coin_menu_cursor, coin_to_credit_man;
extern char bookkeep_assignment[];

/* Takes the coin settings out of the saved options. */
void coin_settings_load(void)
{
    coin_menu_cursor = 4;
    chute_type = bookkeep_assignment[4];
    coin_credit_pair = bookkeep_assignment[9];
    credit_to_start = bookkeep_assignment[5];
    credit_to_continue = bookkeep_assignment[7];
    coin_manual_page = bookkeep_assignment[0xA];
    coin_setting_no = bookkeep_assignment[0xB];
    D_580D79 = bookkeep_assignment[0xD];
    D_580D7F = bookkeep_assignment[0xE];
    bonus_adder = bookkeep_assignment[0xF];
    coin_to_credit_man = bookkeep_assignment[0x10];
    chute1_coin_rate_man = bookkeep_assignment[0x11];
    chute2_coin_rate_man = bookkeep_assignment[0x12];
    bonus_adder_man = bookkeep_assignment[0x13];
}
