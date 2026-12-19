/* FUNC 0x72394 0xC8 */
extern unsigned char F_39EC(unsigned char, int, int);
extern void F_7568();
extern unsigned char D_580D7C;
extern unsigned char D_580F08, D_580F09;
extern unsigned int D_5813F0;

void F_72394(unsigned char a)
{
    if (F_39EC(a, 0, 0)) {
        F_7568(0xA02E24);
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
