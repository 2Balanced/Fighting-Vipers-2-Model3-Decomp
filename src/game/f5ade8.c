/* FUNC 0x5ADE8 0x100 */
extern unsigned char who_plays, match_no;
extern int vblank_count;
extern void draw_picture(int, int, int, int);
extern void erase_picture(int, int, int, int);
extern void draw_digit_3x2(int, int, int, int);

/* STAGE and its number, FINAL STAGE or a blinking BONUS STAGE. */
void draw_stage_number(void)
{
    if (who_plays == 3)
        return;
    if (match_no == 9) {
        draw_picture(0x40, 1, 0x2c, 0);
        draw_picture(0x42, 0xf, 0x2c, 0);
    } else if (match_no == 8) {
        if ((vblank_count & 0x1f) <= 0x18) {
            draw_picture(0x3f, 1, 0x2c, 0);
            draw_picture(0x42, 0x10, 0x2c, 0);
        } else {
            erase_picture(0x3f, 1, 0x2c, 0);
            erase_picture(0x42, 0x10, 0x2c, 0);
        }
    } else {
        draw_picture(0x42, 1, 0x2c, 0);
        draw_digit_3x2(match_no, 0xe, 0x2c, 0);
    }
}
