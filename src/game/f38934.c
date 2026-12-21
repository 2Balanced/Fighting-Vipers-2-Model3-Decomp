/* FUNC 0x38934 0x4C */
extern int tile_colors_requested;
extern unsigned char billboard_request;
extern unsigned int game_para_disp;
extern void clear_layers_0_2(void);
extern void load_over_tiles(void);

/* Main mode RESULT_INT. */
void game_disp_result_int(void)
{
    tile_colors_requested = 1;
    clear_layers_0_2();
    load_over_tiles();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}
