/* FUNC 0x6D558 0x54 */
extern unsigned char country_code_count, country_unlocked, sub_mode_request;
extern void save_bookkeep_assignment(void);

/* Saves the options and leaves the page. */
void game_assignments_exit(void)
{
    unsigned char zero = 0;

    country_code_count = zero;
    country_unlocked = zero;
    save_bookkeep_assignment();
    sub_mode_request = zero;
}
