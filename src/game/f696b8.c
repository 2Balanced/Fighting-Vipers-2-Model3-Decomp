/* FUNC 0x696B8 0x5C */
extern void name_entry_init(void);
extern void name_entry_input(void);
extern void name_entry_show(void);
extern unsigned char D_58FD9B;

/* Runs the state of the name entry. */
void name_entry_run(void)
{
    switch (D_58FD9B) {
    case 0: name_entry_init(); break;
    case 1: name_entry_input(); break;
    case 2: name_entry_show(); break;
    }
}
