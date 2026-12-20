/* FUNC 0x69FC8 0x64 */
/* RODATA 0xB24F4 */
extern unsigned char D_58FD9B;
extern unsigned char D_580B48;
extern unsigned int D_58FD54;
extern float D_580B70;

extern void clear_layers_0_2();
extern void name_cube_save();
extern void bookkeep_save_rankings();

/* The older name entry: ends it and saves the name. */
void name_cube_done(void)
{
    D_58FD9B = 2;
    D_580B48 = D_580B48 - 1;
    D_58FD54 = 0x80;
    D_580B70 = -0.5f;
    clear_layers_0_2();
    name_cube_save();
    bookkeep_save_rankings();
}
