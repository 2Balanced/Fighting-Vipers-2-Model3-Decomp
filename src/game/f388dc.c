/* FUNC 0x388DC 0x24 */
extern void draw_game_over(void);
extern void draw_viper_rank(void);

/* Main mode OVER_DSP. */
void game_disp_over(void)
{
    draw_game_over();
    draw_viper_rank();
}
