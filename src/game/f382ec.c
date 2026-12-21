/* FUNC 0x382EC 0x40 */
extern int D_274634;
extern unsigned int game_para_disp;
extern void clear_layers_0_2(void);
extern void load_adv_tiles(void);
extern void tilemap_set_tile_0_empty(void);

/* Main mode ADV_INT. */
void game_disp_adv_int(void)
{
    D_274634 = 1;
    clear_layers_0_2();
    game_para_disp = 0x2000;
    load_adv_tiles();
    tilemap_set_tile_0_empty();
}
