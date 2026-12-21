/* FUNC 0x59970 0x2BC */
/* DATA 0x27963A */
extern unsigned int sub_mode_mask;
extern int game_timer;
extern unsigned char survival_mode;
extern void draw_digit_3x4(unsigned short, short, short, short);
extern void draw_digit_2x4(unsigned short, short, short, short);
extern void erase_tiles(short w, short h, short x, short y, short f);

unsigned char round_timer_blink = 0;

/* Draws the time left in the round. */
void draw_round_timer(void)
{
    unsigned short t = (unsigned short)(game_timer + 0x3F) / 64;
    unsigned short c, b, a;

    c = t / 100;
    if (c == 1)
        b = (t - 100) / 10;
    else
        b = t / 10;
    a = t % 10;
    if ((sub_mode_mask & 0x28000) || (b == 0 && a == 0)) {
        round_timer_blink = 0;
    } else {
        if (game_timer < 0x40) {
            if (!(game_timer & 1))
                round_timer_blink++;
        } else if (game_timer < 0x80) {
            if (!(game_timer & 3))
                round_timer_blink++;
        } else if (game_timer < 0xC0) {
            if (game_timer % 6 == 0)
                round_timer_blink++;
        } else if (game_timer < 0x100) {
            if (!(game_timer & 7))
                round_timer_blink++;
        } else if (game_timer < 0x140) {
            if (game_timer % 10 == 0)
                round_timer_blink++;
        } else if (game_timer < 0x280) {
            if (game_timer % 12 == 0)
                round_timer_blink++;
        } else {
            round_timer_blink = 0;
        }
    }
    if (!(round_timer_blink & 1)) {
        if (survival_mode == 0) {
            draw_digit_3x4(b, 0x1C, 3, 0);
            draw_digit_3x4(a, 0x1F, 3, 0);
        } else {
            if (c != 0)
                draw_digit_2x4(c, 0x1C, 3, 0);
            else
                erase_tiles(2, 4, 0x1C, 3, 0);
            draw_digit_2x4(b, 0x1E, 3, 0);
            draw_digit_2x4(a, 0x20, 3, 0);
        }
    } else {
        erase_tiles(6, 4, 0x1C, 3, 0);
    }
}
