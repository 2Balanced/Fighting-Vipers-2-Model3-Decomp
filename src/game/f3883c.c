/* FUNC 0x3883C 0x3C */
extern int tile_colors_requested;
extern unsigned char name_colors_loaded;
extern void clear_layers_0_2(void);
extern void load_name_tiles(void);

/* Main mode NAME_INT. */
void game_disp_name_int(void)
{
    tile_colors_requested = 1;
    name_colors_loaded = 0;
    clear_layers_0_2();
    load_name_tiles();
}
