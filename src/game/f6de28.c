/* FUNC 0x6DE28 0x108 */
#include "book.h"

extern Settings D_120520;
extern unsigned char D_580D75, D_580D76, D_580D77, D_580D78, D_580D79, D_580D7A;
extern unsigned char D_580D7B, D_580D7C, D_580D7D, D_580D7E, D_580D7F, D_580D80, D_580D83;
extern unsigned char D_58FD9B;
extern void save_bookkeep_assignment(void);

/* Puts the coin settings back into the saved options and leaves the page. */
void coin_settings_save(void)
{
    D_58FD9B = 0;
    D_120520.chute_type = D_580D7C;
    D_120520.credit_pair = D_580D7E;
    D_120520.credit_to_start = D_580D7A;
    D_120520.credit_to_continue = D_580D78;
    D_120520.manual_page = D_580D77;
    D_120520.setting_no = D_580D75;
    D_120520.bD = D_580D79;
    D_120520.bE = D_580D7F;
    D_120520.bonus_adder = D_580D7B;
    D_120520.coin_to_credit_man = D_580D83;
    D_120520.chute1_coin_rate_man = D_580D80;
    D_120520.chute2_coin_rate_man = D_580D7D;
    D_120520.bonus_adder_man = D_580D76;
    save_bookkeep_assignment();
}
