/* FUNC 0x33B04 0xB4 */
extern int jtag_id_place, jtag_id_bits, jtag_id_command_0, jtag_id_command_1, jtag_id_command_2,
    jtag_id_command_bits;
extern char jtag_zeros[], jtag_mask_none[];
extern void jtag_clock();
extern void jtag_scan();

/* Resets the test ports and reads the chips' identification once. */
void jtag_reset(void)
{
    unsigned int buf[12];
    int pair[2];
    unsigned int i;

    for (i = 1; i <= 6; i++)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
    pair[0] = 3;
    pair[1] = jtag_id_place;
    jtag_scan(buf, jtag_zeros, jtag_mask_none, jtag_id_bits, jtag_id_command_0, jtag_id_command_1,
              jtag_id_command_2, jtag_id_command_bits, pair);
}
