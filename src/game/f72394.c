/* FUNC 0x72394 0xC8 */
extern unsigned char credit_take(unsigned char, int, int);
extern void sound_queue();
extern unsigned char chute_type;
extern unsigned char bonus_remain1, bonus_remain2;
extern unsigned int game_flags;

/* Takes a credit for joining. */
void credit_join(unsigned char a)
{
    if (credit_take(a, 0, 0)) {
        sound_queue(0xA02E24);
        if (a == 1) {
            bonus_remain1 = 0;
            game_flags |= 0x20000000;
            if (chute_type == 1) return;
            bonus_remain2 = 0;
        } else {
            bonus_remain2 = 0;
            game_flags |= 0x10000000;
            if (chute_type == 1) return;
            bonus_remain1 = 0;
        }
    }
}
