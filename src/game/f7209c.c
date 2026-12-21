/* FUNC 0x7209C 0xBC */
extern unsigned int buttons_pressed, game_flags;
extern unsigned char last_player;
extern unsigned int *entry1_ptr, *entry2_ptr;
extern void credit_join(int);
extern void credit_begin(int);

/* Start during the attract mode and the choice of the fighter. */
void start_button_begin(void)
{
    unsigned int a = buttons_pressed;
    unsigned int b = game_flags;

    if ((a & 0x10) && !(b & 0x20000000) && !(*entry1_ptr & 0xe)) {
        if (last_player == 2)
            credit_join(1);
        else
            credit_begin(1);
    } else if ((a & 0x20) && !(b & 0x10000000) && !(*entry2_ptr & 0xe)) {
        if (last_player == 1)
            credit_join(2);
        else
            credit_begin(2);
    }
}
