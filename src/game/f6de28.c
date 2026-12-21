/* FUNC 0x6DE28 0x108 */
#include "book.h"

extern Settings D_120520;
extern unsigned char coin_setting_no, bonus_adder_man, coin_manual_page, credit_to_continue, D_580D79,
    credit_to_start;
extern unsigned char bonus_adder, chute_type, chute2_coin_rate_man, coin_credit_pair, D_580D7F,
    chute1_coin_rate_man, coin_to_credit_man;
extern unsigned char sub_mode_request;
extern void save_bookkeep_assignment(void);

/* Puts the coin settings back into the saved options and leaves the page. */
void coin_settings_save(void)
{
    sub_mode_request = 0;
    D_120520.chute_type = chute_type;
    D_120520.credit_pair = coin_credit_pair;
    D_120520.credit_to_start = credit_to_start;
    D_120520.credit_to_continue = credit_to_continue;
    D_120520.manual_page = coin_manual_page;
    D_120520.setting_no = coin_setting_no;
    D_120520.bD = D_580D79;
    D_120520.bE = D_580D7F;
    D_120520.bonus_adder = bonus_adder;
    D_120520.coin_to_credit_man = coin_to_credit_man;
    D_120520.chute1_coin_rate_man = chute1_coin_rate_man;
    D_120520.chute2_coin_rate_man = chute2_coin_rate_man;
    D_120520.bonus_adder_man = bonus_adder_man;
    save_bookkeep_assignment();
}
