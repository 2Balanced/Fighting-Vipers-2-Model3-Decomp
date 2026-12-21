/* FUNC 0x6D5AC 0x58 */
/* DATA 0x2924E4 */
extern unsigned char country_code_count;
extern int buttons_pressed;
extern unsigned char D_2924FC;

/* The buttons of the hidden line, one after another: left or start of player 1 three times, right
   or start twice, left or start. */
int D_2924E4[] = {32784, 32784, 32784, 16400, 16400, 32784};

/* The buttons that unlock the option COUNTRY, one after another. */
void country_code_step(void)
{
    if (buttons_pressed & D_2924E4[country_code_count])
        country_code_count++;
    else
        country_code_count = 0;
    if (country_code_count == 6)
        D_2924FC = 1;
}
