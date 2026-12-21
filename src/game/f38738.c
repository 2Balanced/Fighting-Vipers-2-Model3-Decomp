/* FUNC 0x38738 0x4C */
extern unsigned int tile_colors_requested;
extern unsigned char over_colors_loaded;
extern unsigned int game_para_disp;
extern void clear_layers_0_2(void);
extern void load_continue_tiles(void);

/* Main mode CONTINUE_INT. */
void game_disp_continue_int(void)
{
    tile_colors_requested = 1;
    over_colors_loaded = 0;
    clear_layers_0_2();
    load_continue_tiles();
    game_para_disp |= 0x2000;
}
