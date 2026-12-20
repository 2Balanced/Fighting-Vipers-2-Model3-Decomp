/* FUNC 0x721D8 0x150 */
extern unsigned char D_5814A9, D_581592, D_580D7C, D_580F08, D_580F09, D_58145F;
extern int D_5813F0, D_580EA0, D_580EA4;
extern unsigned char credit_take(int, int, int);
extern void sound_queue();

/* Takes a credit for a new game; with punch, kick and guard held it is the survival mode. */
void credit_begin(unsigned char n)
{
    unsigned char old;

    if (credit_take(n, 0, 0) != 0) {
        sound_queue(0xA02E24);
        old = D_5814A9;
        D_5814A9 = n;
        D_581592 = old;
        if (n == 1) {
            D_580F08 = 0;
            D_5813F0 |= 0x20000000;
            if (D_580D7C != 1)
                D_580F09 = 0;
            if ((D_5813F0 & 4) && (D_580EA4 & 0x10) && (D_580EA0 & 0x700) == 0x700)
                D_58145F = n;
        } else {
            D_580F09 = 0;
            D_5813F0 |= 0x10000000;
            if (D_580D7C != 1)
                D_580F08 = 0;
            if ((D_5813F0 & 4) && (D_580EA4 & 0x20) && (D_580EA0 & 0x70000) == 0x70000)
                D_58145F = n;
        }
    }
}
