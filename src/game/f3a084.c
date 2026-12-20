/* FUNC 0x3A084 0x28 */
extern int window_open(int, int);

/* Opens the main menu. */
int window_open_main(void)
{
    return window_open(-1, 0);
}
