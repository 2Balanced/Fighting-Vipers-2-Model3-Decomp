/* FUNC 0x70054 0x2C */
extern int play_time[];
extern unsigned char play_time_on[];

/* Forgets how long a player has played. */
void player_clear_play_time(unsigned char i)
{
    play_time[i] = 0;
    play_time_on[i] = 0;
}
