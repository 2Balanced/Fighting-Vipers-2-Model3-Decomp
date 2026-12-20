/* FUNC 0x6A924 0x50 */
extern unsigned char D_58FD9B;
extern int D_58FD54;
extern unsigned char D_580B48;

extern void clear_layers_0_2(void);
extern void name_entry_save(void);
extern void bookkeep_save_rankings(void);

/* Ends the input and saves the name. */
void name_entry_done(void)
{
    D_58FD9B = 2;
    D_58FD54 = 0x80;
    D_580B48--;
    clear_layers_0_2();
    name_entry_save();
    bookkeep_save_rankings();
}
