/* FUNC 0x335A0 0x20C */
extern int jtag_state;
extern int jtag_id_command_0, jtag_id_command_1, jtag_id_command_2, jtag_id_command_bits, jtag_id_place;
extern int jtag_sent_command_0, jtag_sent_command_1, jtag_sent_command_2, jtag_sent_bits, jtag_sent_place;
extern void jtag_clock(), jtag_shift_data(), jtag_shift_command();

/* Sends the bits b to chip m and takes the bits a that come out. The command (e, f, h; k bits) is only
   sent when it or the chip has changed. */
void jtag_scan(int *a, int *b, int *c, int d, int e, int f, int h, int k, int *m)
{
    int i;

    if (jtag_state == -1) {
        for (i = 1; i <= 6; i++)
            jtag_clock(0, 1);
        jtag_clock(0, 0);
        jtag_state = 0;
        jtag_sent_command_0 = jtag_id_command_0;
        jtag_sent_command_1 = jtag_id_command_1;
        jtag_sent_command_2 = jtag_id_command_2;
        jtag_sent_bits = jtag_id_command_bits;
        jtag_sent_place = jtag_id_place;
    }
    if (e == jtag_sent_command_0 && f == jtag_sent_command_1 && h == jtag_sent_command_2 &&
        k == jtag_sent_bits && m[1] == jtag_sent_place) {
        jtag_shift_data(a, b, c, d, 0, m[0]);
    } else {
        jtag_shift_command(e, f, h, k, m[1]);
        jtag_shift_data(a, b, c, d, -1, m[0]);
        jtag_sent_command_0 = e;
        jtag_sent_command_1 = f;
        jtag_sent_command_2 = h;
        jtag_sent_bits = k;
        jtag_sent_place = m[1];
    }
}
