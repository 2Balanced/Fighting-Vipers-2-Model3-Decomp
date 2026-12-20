/* FUNC 0x5EF68 0x60 */
extern int D_5813F0, D_75108, D_7510C;
extern int entry_start_task(int, int, int);

/* Starts the task of each player who pressed start. */
void entry_start_tasks(void)
{
    int p = D_5813F0;

    p = entry_start_task(p, D_75108, 0x20000000);
    p = entry_start_task(p, D_7510C, 0x10000000);
    D_5813F0 = p;
}
