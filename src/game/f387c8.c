/* FUNC 0x387C8 0x3C */
extern unsigned int D_58FD5C;
extern unsigned char D_293A9C;
extern void clear_layers_0_2(void);

/* Main mode INTRUDE_INT. */
void game_disp_intrude_int(void)
{
    clear_layers_0_2();
    D_293A9C = 7;
    D_58FD5C |= 0x2000;
}
