/* FUNC 0x5CD14 0xB0 */
extern unsigned char match_no;
extern void draw_picture(int, int, int, int);
extern void draw_digit_3x2(int, int, int, int);

/* ROUND and the number of the opponent in the survival mode. */
void draw_survival_round(void)
{
    unsigned char v = match_no;
    unsigned char tens = v / 10;
    unsigned char ones = v % 10;

    draw_picture(0x41, 1, 0x2c, 0);
    if (tens == 0) {
        draw_digit_3x2(ones, 0xf, 0x2c, 0);
    } else {
        draw_digit_3x2(tens, 0xf, 0x2c, 0);
        draw_digit_3x2(ones, 0x12, 0x2c, 0);
    }
}
