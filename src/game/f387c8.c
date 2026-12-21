/* FUNC 0x387C8 0x3C */
extern unsigned int game_para_disp;
extern unsigned char billboard_request;
extern void clear_layers_0_2(void);

/* Main mode INTRUDE_INT. */
void game_disp_intrude_int(void)
{
    clear_layers_0_2();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}
