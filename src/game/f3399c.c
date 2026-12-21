/* FUNC 0x3399C 0x168 */
extern unsigned int jtag_command_bits;
extern int jtag_clock();

/* Shifts a command of up to 96 bits into the chip at place s; all others get the command to let the
   data pass. */
void jtag_shift_command(unsigned int a, unsigned int b, unsigned int c, unsigned int n, unsigned int s)
{
    unsigned int i, k, bit, last;

    jtag_clock(0, 1);
    jtag_clock(0, 1);
    jtag_clock(0, 0);
    jtag_clock(0, 0);
    for (i = 0; i < jtag_command_bits; i++) {
        last = i == jtag_command_bits - 1;
        if (i >= s && i < s + n) {
            k = i - s;
            if (k < 0x20)
                bit = (c >> (k & 0x1F)) & 1;
            else if (k < 0x40)
                bit = (b >> (k & 0x1F)) & 1;
            else
                bit = (a >> (k & 0x1F)) & 1;
        } else
            bit = 1;
        jtag_clock(bit, last);
    }
    jtag_clock(0, 1);
    jtag_clock(0, 1);
}
