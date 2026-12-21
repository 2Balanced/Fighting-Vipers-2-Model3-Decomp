/* FUNC 0x6D400 0x18 */
extern char bookkeep_assignment[];

/* The option at 0x31, which is on no page. Nothing calls it. */
void toggle_option_31(void)
{
    bookkeep_assignment[0x31] ^= 1;
}
