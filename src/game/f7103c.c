/* FUNC 0x7103C 0x34 */
extern int *player0_ptr, *player1_ptr;
extern int next_fighter(int *);

/* The next fighter for both sides. Nothing calls it. */
void next_fighters(void)
{
    next_fighter(player0_ptr);
    next_fighter(player1_ptr);
}
