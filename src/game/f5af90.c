/* FUNC 0x5AF90 0x30 */
extern void draw_picture(int, int, int, int);

/* Covers the screen with the viper and the words FIGHTING VIPERS 2 while a match is prepared. */
void draw_round_mask(void)
{
    draw_picture(0x5E, 0, 0, 0);
}
