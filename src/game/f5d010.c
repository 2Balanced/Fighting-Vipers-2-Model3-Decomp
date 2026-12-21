/* FUNC 0x5D010 0x10 */
extern unsigned char sudden_death_noted;

/* Both would have won: draw_round_marks takes back the last disc of each. */
void note_sudden_death(void)
{
    sudden_death_noted = 1;
}
