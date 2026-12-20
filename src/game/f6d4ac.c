/* FUNC 0x6D4AC 0x18 */
extern char D_120520[];

/* SUPER K.O.: on or off. */
void toggle_super_ko(void)
{
    D_120520[0x34] ^= 1;
}
