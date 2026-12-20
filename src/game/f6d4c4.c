/* FUNC 0x6D4C4 0x18 */
extern unsigned char D_120520[];

/* The option at 0x39, which is on no page. Nothing calls it. */
void toggle_option_39(void)
{
    D_120520[0x39] ^= 1;
}
