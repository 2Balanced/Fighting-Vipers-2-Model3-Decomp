/* FUNC 0x3883C 0x3C */
extern int D_274634;
extern unsigned char D_279657;
extern void clear_layers_0_2(void);
extern void load_name_tiles(void);

/* Main mode NAME_INT. */
void game_disp_name_int(void)
{
    D_274634 = 1;
    D_279657 = 0;
    clear_layers_0_2();
    load_name_tiles();
}
