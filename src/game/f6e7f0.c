/* FUNC 0x6E7F0 0x1C */
extern unsigned char D_580D77, D_580D82;

/* MANUAL SETTING: opens the second page. */
void open_manual_setting(void)
{
    D_580D77 = 1;
    D_580D82 = 4;
}
