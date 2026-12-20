/* FUNC 0x5ADE8 0x100 */
extern unsigned char D_58145A, D_58145C;
extern int D_5819F8;
extern void draw_picture(int, int, int, int);
extern void erase_picture(int, int, int, int);
extern void draw_digit_3x2(int, int, int, int);

/* STAGE and its number, FINAL STAGE or a blinking BONUS STAGE. */
void draw_stage_number(void)
{
    if (D_58145A == 3)
        return;
    if (D_58145C == 9) {
        draw_picture(0x40, 1, 0x2c, 0);
        draw_picture(0x42, 0xf, 0x2c, 0);
    } else if (D_58145C == 8) {
        if ((D_5819F8 & 0x1f) <= 0x18) {
            draw_picture(0x3f, 1, 0x2c, 0);
            draw_picture(0x42, 0x10, 0x2c, 0);
        } else {
            erase_picture(0x3f, 1, 0x2c, 0);
            erase_picture(0x42, 0x10, 0x2c, 0);
        }
    } else {
        draw_picture(0x42, 1, 0x2c, 0);
        draw_digit_3x2(D_58145C, 0xe, 0x2c, 0);
    }
}
