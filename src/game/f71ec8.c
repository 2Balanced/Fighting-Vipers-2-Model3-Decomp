/* FUNC 0x71EC8 0x150 */
extern int game_flags, buttons_pressed;
extern unsigned char who_plays, last_player, D_581691, D_581693;
extern int *entry1_ptr, *entry2_ptr;
extern void credit_continue(unsigned char), credit_continue_vs(unsigned char);
extern void start_button_take(void);

/* At CONTINUE and at the end: go on, or a new game. */
void start_button_continue(void)
{
    int a = game_flags;
    unsigned char m = who_plays;
    int b = buttons_pressed;
    int c = *entry1_ptr;
    int d = *entry2_ptr;

    if (m == 1) {
        if ((b & 0x10) && !(c & 2) && !(a & 0x20000000))
            credit_continue(1);
    } else if (m == 2) {
        if ((b & 0x20) && !(d & 2) && !(a & 0x10000000))
            credit_continue(2);
    } else if (m == 3) {
        int same = D_581691 == D_581693;

        if (last_player == 1 && !(b & 0x10)) {
            if (same) {
                if (!(c & 0xE) && !(a & 0x20000000))
                    credit_continue_vs(1);
            } else
                start_button_take();
        } else if (last_player == 2 && !(b & 0x20)) {
            if (!same)
                start_button_take();
            else if (!(*entry2_ptr & 0xE) && !(a & 0x10000000))
                credit_continue_vs(2);
        }
    }
}
