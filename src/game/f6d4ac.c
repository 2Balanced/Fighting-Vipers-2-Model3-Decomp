/* FUNC 0x6D4AC 0x18 */
extern char bookkeep_assignment[];

/* SUPER K.O.: on or off. */
void toggle_super_ko(void)
{
    bookkeep_assignment[0x34] ^= 1;
}
