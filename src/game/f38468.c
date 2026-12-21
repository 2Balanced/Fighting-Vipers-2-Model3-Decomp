/* FUNC 0x38468 0x44 */
extern void draw_select_names(void);
extern void draw_select_credits(void);
extern unsigned int sub_mode_mask;
extern unsigned char survival_mode;

/* Main mode SEL_DSP: the choice of a fighter. */
void game_disp_sel(void)
{
    draw_select_names();
    if ((sub_mode_mask & 0x40000000) && survival_mode == 0)
        draw_select_credits();
}
