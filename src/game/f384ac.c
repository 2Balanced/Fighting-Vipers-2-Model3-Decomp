/* FUNC 0x384AC 0x6C */
extern int D_274634, D_274638, game_para_disp, D_274654;
extern unsigned char D_293A9C, D_279654, D_2742E4;
extern void tilemap_set_tile_0_filled(void);

/* Main mode GAME_INT. */
void game_disp_game_int(void)
{
    D_274634 = 1;
    D_274638 = 1;
    game_para_disp = 0;
    D_274654 = 0xF00;
    tilemap_set_tile_0_filled();
    D_293A9C = 2;
    D_279654 = 0;
    D_2742E4 = 0;
}
