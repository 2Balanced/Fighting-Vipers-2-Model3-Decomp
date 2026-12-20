/* FUNC 0x335A0 0x20C */
extern int D_580CA0;
extern int D_580BC4, D_580C50, D_580C44, D_580C48, D_580C54;
extern int D_580C98, D_580C9C, D_580C8C, D_580C94, D_580C90;
extern void jtag_clock(), jtag_shift_data(), jtag_shift_command();

/* Sends the bits b to chip m and takes the bits a that come out. The command (e, f, h; k bits) is only
   sent when it or the chip has changed. */
void jtag_scan(int *a, int *b, int *c, int d, int e, int f, int h, int k, int *m)
{
    int i;

    if (D_580CA0 == -1) {
        for (i = 1; i <= 6; i++)
            jtag_clock(0, 1);
        jtag_clock(0, 0);
        D_580CA0 = 0;
        D_580C98 = D_580BC4;
        D_580C9C = D_580C50;
        D_580C8C = D_580C44;
        D_580C94 = D_580C48;
        D_580C90 = D_580C54;
    }
    if (e == D_580C98 && f == D_580C9C && h == D_580C8C && k == D_580C94 && m[1] == D_580C90) {
        jtag_shift_data(a, b, c, d, 0, m[0]);
    } else {
        jtag_shift_command(e, f, h, k, m[1]);
        jtag_shift_data(a, b, c, d, -1, m[0]);
        D_580C98 = e;
        D_580C9C = f;
        D_580C8C = h;
        D_580C94 = k;
        D_580C90 = m[1];
    }
}
