/* FUNC 0x384AC 0x6C */
extern int tile_colors_requested, fight_tiles_requested, game_para_disp, layer_priority;
extern unsigned char billboard_request, rank_glow_step, viper_rank_drawn;
extern void tilemap_set_tile_0_filled(void);

/* Main mode GAME_INT. */
void game_disp_game_int(void)
{
    tile_colors_requested = 1;
    fight_tiles_requested = 1;
    game_para_disp = 0;
    layer_priority = 0xF00;
    tilemap_set_tile_0_filled();
    billboard_request = 2;
    rank_glow_step = 0;
    viper_rank_drawn = 0;
}
