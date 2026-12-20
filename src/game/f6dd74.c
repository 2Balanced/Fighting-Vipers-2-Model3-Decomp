/* FUNC 0x6DD74 0xB4 */
extern unsigned char D_580D75, D_580D76, D_580D77, D_580D78, D_580D79;
extern unsigned char D_580D7A, D_580D7B, D_580D7C, D_580D7D, D_580D7E;
extern unsigned char D_580D7F, D_580D80, D_580D82, D_580D83;
extern char D_120520[];

/* Takes the coin settings out of the saved options. */
void coin_settings_load(void)
{
    D_580D82 = 4;
    D_580D7C = D_120520[4];
    D_580D7E = D_120520[9];
    D_580D7A = D_120520[5];
    D_580D78 = D_120520[7];
    D_580D77 = D_120520[0xA];
    D_580D75 = D_120520[0xB];
    D_580D79 = D_120520[0xD];
    D_580D7F = D_120520[0xE];
    D_580D7B = D_120520[0xF];
    D_580D83 = D_120520[0x10];
    D_580D80 = D_120520[0x11];
    D_580D7D = D_120520[0x12];
    D_580D76 = D_120520[0x13];
}
