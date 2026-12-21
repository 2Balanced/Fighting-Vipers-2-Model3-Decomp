/* FUNC 0x69FC8 0x64 */
/* RODATA 0xB24F4 */
extern unsigned char sub_mode_request;
extern unsigned char name_letter_no;
extern unsigned int mode_timer;
extern float name_cube_slide;

extern void clear_layers_0_2();
extern void name_cube_save();
extern void bookkeep_save_rankings();

/* The older name entry: ends it and saves the name. */
void name_cube_done(void)
{
    sub_mode_request = 2;
    name_letter_no = name_letter_no - 1;
    mode_timer = 0x80;
    name_cube_slide = -0.5f;
    clear_layers_0_2();
    name_cube_save();
    bookkeep_save_rankings();
}
