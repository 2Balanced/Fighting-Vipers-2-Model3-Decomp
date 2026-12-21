/* FUNC 0x6E82C 0x48 */
extern unsigned char coin_setting_no;

/* MANUAL SETTING: a value of the second page, 1 to 9. */
void change_manual_value(signed char a, signed char *p)
{
    coin_setting_no = 0;
    *p += a;
    if (*p <= 0)
        *p = 9;
    else if (*p > 9)
        *p = 1;
}
