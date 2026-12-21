/* FUNC 0x5B08C 0xFC */
extern unsigned char survival_mode, match_no, round_no;
extern unsigned int game_flags;
extern void draw_sudden_death(void);
extern void draw_picture(int, int, int, int);

/* ROUND and its number, in the survival mode the number of the opponent; or SUDDEN DEATH. */
void draw_round_number(void)
{
    if (survival_mode == 0) {
        if (game_flags & 0x8000000) {
            draw_sudden_death();
        } else {
            draw_picture(0x2d, 0xd, 0xf, 0);
            draw_picture(round_no + 0x18, 0x29, 0x17, 0);
        }
    } else {
        unsigned char a = (unsigned)match_no / 10;
        unsigned char b = (unsigned)match_no % 10;
        draw_picture(0x2d, 0xd, 0xf, 0);
        if (a == 0) {
            draw_picture(b + 0x18, 0x29, 0x17, 0);
        } else {
            draw_picture(a + 0x18, 0x29, 0x17, 0);
            draw_picture(b + 0x23, 0x30, 0x17, 0);
        }
    }
}
