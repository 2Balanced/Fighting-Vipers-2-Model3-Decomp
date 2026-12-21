/* FUNC 0x6D558 0x54 */
extern unsigned char country_code_count, D_2924FC, sub_mode_request;
extern void save_bookkeep_assignment(void);

/* Saves the options and leaves the page. */
void game_assignments_exit(void)
{
    unsigned char zero = 0;

    country_code_count = zero;
    D_2924FC = zero;
    save_bookkeep_assignment();
    sub_mode_request = zero;
}
