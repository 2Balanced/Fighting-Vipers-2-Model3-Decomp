/* FUNC 0x39AD4 0x28 */
extern int window_change_value(int, int, int);

/* Lowers the value of the chosen line by its large step. */
int window_value_down_fast(int a)
{
    return window_change_value(a, 1, -1);
}
