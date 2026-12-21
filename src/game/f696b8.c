/* FUNC 0x696B8 0x5C */
extern void name_entry_init(void);
extern void name_entry_input(void);
extern void name_entry_show(void);
extern unsigned char sub_mode_request;

/* Runs the state of the name entry. */
void name_entry_run(void)
{
    switch (sub_mode_request) {
    case 0: name_entry_init(); break;
    case 1: name_entry_input(); break;
    case 2: name_entry_show(); break;
    }
}
