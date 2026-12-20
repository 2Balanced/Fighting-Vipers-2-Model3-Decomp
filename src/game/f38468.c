/* FUNC 0x38468 0x44 */
extern void draw_select_names(void);
extern void draw_select_credits(void);
extern unsigned int D_58FD50;
extern unsigned char D_58145F;

/* Main mode SEL_DSP: the choice of a fighter. */
void game_disp_sel(void)
{
    draw_select_names();
    if ((D_58FD50 & 0x40000000) && D_58145F == 0)
        draw_select_credits();
}
