/* FUNC 0x5EF68 0x60 */
extern int game_flags, entry1_ptr, entry2_ptr;
extern int entry_start_task(int, int, int);

/* Starts the task of each player who pressed start. */
void entry_start_tasks(void)
{
    int p = game_flags;

    p = entry_start_task(p, entry1_ptr, 0x20000000);
    p = entry_start_task(p, entry2_ptr, 0x10000000);
    game_flags = p;
}
