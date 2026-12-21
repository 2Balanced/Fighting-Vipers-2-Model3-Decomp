/* FUNC 0x6DE28 0x108 */
#include "book.h"

extern Settings bookkeep_assignment;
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
    bookkeep_assignment.chute_type = chute_type;
    bookkeep_assignment.credit_pair = coin_credit_pair;
    bookkeep_assignment.credit_to_start = credit_to_start;
    bookkeep_assignment.credit_to_continue = credit_to_continue;
    bookkeep_assignment.manual_page = coin_manual_page;
    bookkeep_assignment.setting_no = coin_setting_no;
    bookkeep_assignment.bD = D_580D79;
    bookkeep_assignment.bE = D_580D7F;
    bookkeep_assignment.bonus_adder = bonus_adder;
    bookkeep_assignment.coin_to_credit_man = coin_to_credit_man;
    bookkeep_assignment.chute1_coin_rate_man = chute1_coin_rate_man;
    bookkeep_assignment.chute2_coin_rate_man = chute2_coin_rate_man;
    bookkeep_assignment.bonus_adder_man = bonus_adder_man;
    save_bookkeep_assignment();
}
