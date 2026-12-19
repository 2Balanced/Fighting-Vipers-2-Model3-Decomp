/* FUNC 0x5ADE8 0x100 */
extern unsigned char D_58145A, D_58145C;
extern int D_5819F8;
extern void F_3BA30(int, int, int, int);
extern void F_3BDB8(int, int, int, int);
extern void F_3C164(int, int, int, int);

void F_5ADE8(void)
{
    if (D_58145A == 3)
        return;
    if (D_58145C == 9) {
        F_3BA30(0x40, 1, 0x2c, 0);
        F_3BA30(0x42, 0xf, 0x2c, 0);
    } else if (D_58145C == 8) {
        if ((D_5819F8 & 0x1f) <= 0x18) {
            F_3BA30(0x3f, 1, 0x2c, 0);
            F_3BA30(0x42, 0x10, 0x2c, 0);
        } else {
            F_3BDB8(0x3f, 1, 0x2c, 0);
            F_3BDB8(0x42, 0x10, 0x2c, 0);
        }
    } else {
        F_3BA30(0x42, 1, 0x2c, 0);
        F_3C164(D_58145C, 0xe, 0x2c, 0);
    }
}
