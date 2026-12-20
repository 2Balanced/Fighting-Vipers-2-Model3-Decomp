/* FUNC 0x72394 0xC8 */
extern unsigned char credit_take(unsigned char, int, int);
extern void sound_queue();
extern unsigned char D_580D7C;
extern unsigned char D_580F08, D_580F09;
extern unsigned int D_5813F0;

/* Takes a credit for joining. */
void credit_join(unsigned char a)
{
    if (credit_take(a, 0, 0)) {
        sound_queue(0xA02E24);
        if (a == 1) {
            D_580F08 = 0;
            D_5813F0 |= 0x20000000;
            if (D_580D7C == 1) return;
            D_580F09 = 0;
        } else {
            D_580F09 = 0;
            D_5813F0 |= 0x10000000;
            if (D_580D7C == 1) return;
            D_580F08 = 0;
        }
    }
}
