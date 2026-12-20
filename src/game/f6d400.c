/* FUNC 0x6D400 0x18 */
extern char D_120520[];

/* The option at 0x31, which is on no page. Nothing calls it. */
void toggle_option_31(void)
{
    D_120520[0x31] ^= 1;
}
