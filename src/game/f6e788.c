/* FUNC 0x6E788 0x68 */
extern signed char chute_type;

/* COIN/CREDIT SETTING: 1 to 27, with individual chutes to 15. The limit is an if statement: the
   compiler turns it into masks, and its jump on !chute_type is what makes the != 0 mask go
   through abs (extsb, srawi, xor, subf); a ?: gives the == 0 mask (addic, subfe) instead. */
void change_coin_setting(signed char a, signed char *p)
{
    int lim;

    if (!chute_type)
        lim = 27;
    else
        lim = 15;
    *p += a;
    if (*p <= 0)
        *p = lim;
    else if (*p > lim)
        *p = 1;
}
