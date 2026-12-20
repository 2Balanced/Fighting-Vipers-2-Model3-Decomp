/* FUNC 0x6F910 0x28 */
extern unsigned char D_580B85, D_580B84, D_58FD9B;

/* Opens the page that clears the bookkeeping; the cursor is on NO. */
void open_bookkeeping_clear(void)
{
    D_580B85 = 1;
    D_580B84 = 0;
    D_58FD9B = 0x1B;
}
