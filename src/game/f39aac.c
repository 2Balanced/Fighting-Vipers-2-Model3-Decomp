/* FUNC 0x39AAC 0x28 */
extern int window_change_value(int, int, int);

/* Lowers the value of the chosen line by one step. */
int window_value_down(int x)
{
    return window_change_value(x, 0, -1);
}
