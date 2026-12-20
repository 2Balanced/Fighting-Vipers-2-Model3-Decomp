/* FUNC 0x39A5C 0x28 */
extern int window_change_value(int, int, int);

/* Raises the value of the chosen line by one step. */
int window_value_up(int x)
{
    return window_change_value(x, 0, 1);
}
