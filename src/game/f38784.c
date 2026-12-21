/* FUNC 0x38784 0x44 */
extern void draw_continue(void);
extern void draw_viper_rank(void);
extern unsigned char viper_rank_drawn;

/* Main mode CONTINUE_DSP. */
void game_disp_continue(void)
{
    draw_continue();
    if (viper_rank_drawn == 0) {
        draw_viper_rank();
        viper_rank_drawn = 1;
    }
}
