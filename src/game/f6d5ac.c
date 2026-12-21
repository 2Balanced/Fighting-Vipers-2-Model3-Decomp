/* FUNC 0x6D5AC 0x58 */
/* DATA 0x2924E4 */
extern unsigned char country_code_count;
extern int buttons_pressed;
extern unsigned char country_unlocked;

/* The buttons of the hidden line, one after another: left or start of player 1 three times, right
   or start twice, left or start. */
int country_code[] = {32784, 32784, 32784, 16400, 16400, 32784};

/* The buttons that unlock the option COUNTRY, one after another. */
void country_code_step(void)
{
    if (buttons_pressed & country_code[country_code_count])
        country_code_count++;
    else
        country_code_count = 0;
    if (country_code_count == 6)
        country_unlocked = 1;
}
