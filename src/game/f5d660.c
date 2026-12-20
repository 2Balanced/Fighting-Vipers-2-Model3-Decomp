/* FUNC 0x5D660 0x30 */
extern int draw_picture(int, int, int, int);

/* Draws the Parental Advisory Warning. */
int draw_advisory(void)
{
    return draw_picture(0x103, 0, 0, 0);
}
