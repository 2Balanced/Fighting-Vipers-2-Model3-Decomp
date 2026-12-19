/* FUNC 0x5CD14 0xB0 */
extern unsigned char D_58145C;
extern void F_3BA30(int, int, int, int);
extern void F_3C164(int, int, int, int);

void F_5CD14(void)
{
    unsigned char v = D_58145C;
    unsigned char tens = v / 10;
    unsigned char ones = v % 10;

    F_3BA30(0x41, 1, 0x2c, 0);
    if (tens == 0) {
        F_3C164(ones, 0xf, 0x2c, 0);
    } else {
        F_3C164(tens, 0xf, 0x2c, 0);
        F_3C164(ones, 0x12, 0x2c, 0);
    }
}
