/* FUNC 0x38884 0x58 */
extern int D_274634;
extern unsigned char D_279655, D_293A9C;
extern unsigned int game_para_disp;
extern void clear_layers_0_2(void);
extern void load_over_tiles(void);

/* Main mode OVER_INT. */
void game_disp_over_int(void)
{
    D_274634 = 1;
    D_279655 = 0;
    clear_layers_0_2();
    load_over_tiles();
    D_293A9C = 7;
    game_para_disp |= 0x2000;
}
