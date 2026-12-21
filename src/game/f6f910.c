/* FUNC 0x6F910 0x28 */
extern unsigned char clear_cursor, completed_timer, sub_mode_request;

/* Opens the page that clears the bookkeeping; the cursor is on NO. */
void open_bookkeeping_clear(void)
{
    clear_cursor = 1;
    completed_timer = 0;
    sub_mode_request = 0x1B;
}
