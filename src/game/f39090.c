/* FUNC 0x39090 0x20 */
extern int D_580E3C, D_580E40, D_580E44;

/* Clears the counters D_580E3C, D_580E40 and D_580E44. */
void clear_play_counts(void)
{
    int zero = 0;

    D_580E3C = zero;
    D_580E40 = zero;
    D_580E44 = zero;
}
