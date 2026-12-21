/* FUNC 0x721D8 0x150 */
extern unsigned char last_player, last_player_before, chute_type, bonus_remain1, bonus_remain2, survival_mode;
extern int game_flags, buttons_held, buttons_pressed;
extern unsigned char credit_take(int, int, int);
extern void sound_queue();

/* Takes a credit for a new game; with punch, kick and guard held it is the survival mode. */
void credit_begin(unsigned char n)
{
    unsigned char old;

    if (credit_take(n, 0, 0) != 0) {
        sound_queue(0xA02E24);
        old = last_player;
        last_player = n;
        last_player_before = old;
        if (n == 1) {
            bonus_remain1 = 0;
            game_flags |= 0x20000000;
            if (chute_type != 1)
                bonus_remain2 = 0;
            if ((game_flags & 4) && (buttons_pressed & 0x10) && (buttons_held & 0x700) == 0x700)
                survival_mode = n;
        } else {
            bonus_remain2 = 0;
            game_flags |= 0x10000000;
            if (chute_type != 1)
                bonus_remain1 = 0;
            if ((game_flags & 4) && (buttons_pressed & 0x20) && (buttons_held & 0x70000) == 0x70000)
                survival_mode = n;
        }
    }
}
