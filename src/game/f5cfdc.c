/* FUNC 0x5CFDC 0x34 */
extern unsigned char round_results[];
extern unsigned char sudden_death_noted;

/* Forgets who won the rounds. */
void clear_round_results(void)
{
    unsigned char i;

    for (i = 0; i <= 11; i++)
        round_results[i] = 0;
    sudden_death_noted = 0;
}
