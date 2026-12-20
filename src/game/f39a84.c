/* FUNC 0x39A84 0x28 */
extern int window_change_value(int, int, int);

/* Raises the value of the chosen line by its large step. */
int window_value_up_fast(int a)
{
    return window_change_value(a, 1, 1);
}
