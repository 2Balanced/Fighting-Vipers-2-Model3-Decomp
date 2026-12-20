/* FUNC 0x5ECAC 0x34 */
extern int erase_tiles_zero(int, int, int, int, int);

/* Takes everything off layer 2 before the round mask is drawn. */
void clear_round_mask(void)
{
    erase_tiles_zero(0x3E, 0x30, 0, 0, 2);
}
