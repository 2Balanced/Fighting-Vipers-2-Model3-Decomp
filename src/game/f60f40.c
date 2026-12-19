/* FUNC 0x60F40 0x130 */
extern unsigned char D_120550, D_580A21, D_580A22;
extern int D_58FD54, D_580A24;
extern const unsigned char D_B17D0[], D_B17DC[];
extern void F_3B498(void);

void F_60F40(void)
{
    if (D_120550 != 0) {
        if (D_58FD54 > 0xDC0) {
            D_580A22 = 0;
            D_580A24 = 0x140;
        } else {
            if (D_580A24 == 0x140) {
                F_3B498();
                D_580A24 = 0;
                D_580A22++;
            }
            D_580A24++;
        }
        D_580A21 = D_B17DC[D_580A22];
    } else {
        if (D_58FD54 > 0xA00) {
            D_580A22 = 0;
            D_580A24 = 0x140;
        } else {
            if (D_580A24 == 0x140) {
                F_3B498();
                D_580A24 = 0;
                D_580A22++;
            }
            D_580A24++;
        }
        D_580A21 = D_B17D0[D_580A22];
    }
}
