/* FUNC 0x6A924 0x50 */
extern unsigned char sub_mode_request;
extern int mode_timer;
extern unsigned char name_letter_no;

extern void clear_layers_0_2(void);
extern void name_entry_save(void);
extern void bookkeep_save_rankings(void);

/* Ends the input and saves the name. */
void name_entry_done(void)
{
    sub_mode_request = 2;
    mode_timer = 0x80;
    name_letter_no--;
    clear_layers_0_2();
    name_entry_save();
    bookkeep_save_rankings();
}
