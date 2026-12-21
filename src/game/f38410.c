/* FUNC 0x38410 0x58 */
extern int tile_colors_requested, game_para_disp, layer_priority;
extern unsigned char viper_rank_drawn;
extern void clear_layers_0_2(void);
extern void load_select_tiles(void);

/* Main mode SEL_INT. */
void game_disp_sel_int(void)
{
    tile_colors_requested = 1;
    clear_layers_0_2();
    game_para_disp |= 0x2000;
    load_select_tiles();
    viper_rank_drawn = 0;
    layer_priority = 0x300;
}
