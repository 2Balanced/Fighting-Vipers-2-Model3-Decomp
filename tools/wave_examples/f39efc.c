/* FUNC 0x39EFC 0xA4 */
/* Calls fn when a button is pressed twice within 30 frames. */
int window_double_press(unsigned int a, unsigned int b, int *state, unsigned int *count, void (*fn)(void))
{
    if (*state == 0) {
        if (a & b) {
            *state = 1;
            *count = 0;
        }
    } else {
        if (++*count > 30) {
            *state = 0;
            *count = 0;
        }
        if (a & b) {
            fn();
            *state = 0;
            *count = 0;
            return 1;
        }
    }
    return 0;
}
