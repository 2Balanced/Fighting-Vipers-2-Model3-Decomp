/* FUNC 0x72158 0x80 */
extern unsigned char credit_take(unsigned char, int, int);
extern unsigned char D_5814A9, D_581592;
extern unsigned int D_5813F0;

/* Takes a credit for going on. D_5814A9 is the player who began, went on or won last. */
void credit_continue(unsigned char key)
{
    if (credit_take(key, 0, 1)) {
        unsigned char old = D_5814A9;
        D_5814A9 = key;
        D_581592 = old;
        if (key == 1)
            D_5813F0 |= 0x20000000;
        else
            D_5813F0 |= 0x10000000;
    }
}
