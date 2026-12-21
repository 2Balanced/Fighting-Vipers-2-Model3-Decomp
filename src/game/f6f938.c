/* FUNC 0x6F938 0x28 */
extern unsigned char clear_cursor, completed_timer, sub_mode_request;

/* Opens the page ALL INITIALIZE; the cursor is on NO. */
void open_all_initialize(void)
{
    clear_cursor = 1;
    completed_timer = 0;
    sub_mode_request = 0x1D;
}
