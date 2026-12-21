/* FUNC 0x72158 0x80 */
extern unsigned char credit_take(unsigned char, int, int);
extern unsigned char last_player, last_player_before;
extern unsigned int game_flags;

/* Takes a credit for going on. last_player is the player who began, went on or won
   last. */
void credit_continue(unsigned char key)
{
    if (credit_take(key, 0, 1)) {
        unsigned char old = last_player;
        last_player = key;
        last_player_before = old;
        if (key == 1)
            game_flags |= 0x20000000;
        else
            game_flags |= 0x10000000;
    }
}
