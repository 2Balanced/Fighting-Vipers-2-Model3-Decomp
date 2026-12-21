/* FUNC 0x32334 0x114 */
extern int jtag_mask_all[], chip_video[];
extern int jtag_other_chips, video_mode_bits;
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();

/* Sends 256 colours to the video chip's brightness table. */
void gamma_load(int *p)
{
    int d[2], s[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, chip_video);
    s[0] = 0x100;
    jtag_scan(d, s, jtag_mask_all, jtag_other_chips + 9, 0, 0, 0x10, 5, chip_video);
    for (i = 0; i < 256; i++, p++) {
        s[0] = *p;
        jtag_scan(d, s, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_video);
    }
    jtag_mode_word(0x77, video_mode_bits | 0x4000000, chip_video);
}
