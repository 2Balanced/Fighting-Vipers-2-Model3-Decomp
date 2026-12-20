/* FUNC 0x33D68 0x100 */
/* RODATA 0x92D7C */
extern int D_580BEC;
extern char D_300288[], D_300000[], D_300144[];
extern void jtag_scan();
extern void jtag_scan_compare();
extern void wait_vblank();

/* Reads ('r') or writes ('w') the mode word of a chip. */
int jtag_mode_word(unsigned char type, int b, int q)
{
    int buf[2];

    if (type == 0x72)
        jtag_scan(buf, D_300288, D_300000, D_580BEC + 0x20, 0, 0, 8, 5, q);
    else
        jtag_scan(buf, &b, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, q);
    wait_vblank();
    wait_vblank();
    if (type == 0x77) {
        int buf2[4];

        jtag_scan_compare(buf2, D_300288, D_300000, D_580BEC + 0x20, 0, 0, 8, 5, q,
                &b, "Modeword Update");
    }
    return buf[0];
}
