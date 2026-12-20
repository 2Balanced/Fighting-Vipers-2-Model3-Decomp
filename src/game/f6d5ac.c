/* FUNC 0x6D5AC 0x58 */
/* DATA 0x2924E4 */
extern unsigned char D_580D74;
extern int D_580EA4;
extern unsigned char D_2924FC;

/* The buttons of the hidden line, one after another: left or start of player 1 three times, right
   or start twice, left or start. */
int D_2924E4[] = {32784, 32784, 32784, 16400, 16400, 32784};

/* The buttons that unlock the option COUNTRY, one after another. */
void country_code_step(void)
{
    if (D_580EA4 & D_2924E4[D_580D74])
        D_580D74++;
    else
        D_580D74 = 0;
    if (D_580D74 == 6)
        D_2924FC = 1;
}
