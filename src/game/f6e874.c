/* FUNC 0x6E874 0x1C */
extern unsigned char D_580D77, D_580D82;

/* EXIT of the second page: back to the first one. */
void close_manual_setting(void)
{
    D_580D77 = 0;
    D_580D82 = 3;
}
