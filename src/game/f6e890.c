/* FUNC 0x6E890 0x28 */
extern int sound_queue(int);

/* The sound of a coin. */
int play_coin_sound(void)
{
    return sound_queue(0xA02E23);
}
