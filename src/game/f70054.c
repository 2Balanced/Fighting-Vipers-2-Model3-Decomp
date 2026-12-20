/* FUNC 0x70054 0x2C */
extern int D_58FD84[];
extern unsigned char D_58FDB1[];

/* Forgets how long a player has played. */
void player_clear_play_time(unsigned char i)
{
    D_58FD84[i] = 0;
    D_58FDB1[i] = 0;
}
