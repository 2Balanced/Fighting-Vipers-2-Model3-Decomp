/* FUNC 0x38410 0x58 */
extern int D_274634, game_para_disp, D_274654;
extern unsigned char D_2742E4;
extern void clear_layers_0_2(void);
extern void load_select_tiles(void);

/* Main mode SEL_INT. */
void game_disp_sel_int(void)
{
    D_274634 = 1;
    clear_layers_0_2();
    game_para_disp |= 0x2000;
    load_select_tiles();
    D_2742E4 = 0;
    D_274654 = 0x300;
}
