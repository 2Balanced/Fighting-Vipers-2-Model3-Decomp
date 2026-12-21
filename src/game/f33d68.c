/* FUNC 0x33D68 0x100 */
/* RODATA 0x92D7C */
extern int jtag_other_chips;
extern char jtag_zeros[], jtag_mask_none[], jtag_mask_all[];
extern void jtag_scan();
extern void jtag_scan_compare();
extern void wait_vblank();

/* Reads ('r') or writes ('w') the mode word of a chip. */
int jtag_mode_word(unsigned char type, int b, int q)
{
    int buf[2];

    if (type == 0x72)
        jtag_scan(buf, jtag_zeros, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 8, 5, q);
    else
        jtag_scan(buf, &b, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, q);
    wait_vblank();
    wait_vblank();
    if (type == 0x77) {
        int buf2[4];

        jtag_scan_compare(buf2, jtag_zeros, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 8, 5, q,
                &b, "Modeword Update");
    }
    return buf[0];
}
