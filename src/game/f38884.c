/* FUNC 0x38884 0x58 */
extern int tile_colors_requested;
extern unsigned char over_colors_loaded, billboard_request;
extern unsigned int game_para_disp;
extern void clear_layers_0_2(void);
extern void load_over_tiles(void);

/* Main mode OVER_INT. */
void game_disp_over_int(void)
{
    tile_colors_requested = 1;
    over_colors_loaded = 0;
    clear_layers_0_2();
    load_over_tiles();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}
