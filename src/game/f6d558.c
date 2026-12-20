/* FUNC 0x6D558 0x54 */
extern unsigned char D_580D74, D_2924FC, D_58FD9B;
extern void save_bookkeep_assignment(void);

/* Saves the options and leaves the page. */
void game_assignments_exit(void)
{
    unsigned char zero = 0;

    D_580D74 = zero;
    D_2924FC = zero;
    save_bookkeep_assignment();
    D_58FD9B = zero;
}
