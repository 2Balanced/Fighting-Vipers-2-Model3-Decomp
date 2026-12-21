/* FUNC 0x6D494 0x18 */
extern unsigned char bookkeep_assignment[];

/* The option VS FINISH: a match between two players ends the game for both, instead of the winner
   going on. */
void toggle_vs_finish(void)
{
    bookkeep_assignment[0x38] ^= 1;
}
