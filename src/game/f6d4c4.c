/* FUNC 0x6D4C4 0x18 */
extern unsigned char bookkeep_assignment[];

/* The option at 0x39, which is on no page. Nothing calls it. */
void toggle_option_39(void)
{
    bookkeep_assignment[0x39] ^= 1;
}
