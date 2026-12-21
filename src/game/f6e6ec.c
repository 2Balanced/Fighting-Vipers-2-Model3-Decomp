/* FUNC 0x6E6EC 0x28 */
extern unsigned char coin_setting_no;

/* COIN CHUTE TYPE: common or individual. The coin setting goes back to 1, if it isn't 0. */
void change_chute_type(int a, unsigned char *b)
{
    *b ^= 1;
    if (coin_setting_no)
        coin_setting_no = 1;
}
