/* FUNC 0x38784 0x44 */
extern void draw_continue(void);
extern void draw_viper_rank(void);
extern unsigned char D_2742E4;

/* Main mode CONTINUE_DSP. */
void game_disp_continue(void)
{
    draw_continue();
    if (D_2742E4 == 0) {
        draw_viper_rank();
        D_2742E4 = 1;
    }
}
