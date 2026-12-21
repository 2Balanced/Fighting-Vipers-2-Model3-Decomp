/* FUNC 0x32208 0x12C */
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern int jtag_other_chips, video_mode_bits;
extern int jtag_mask_all[], chip_video[];
extern const unsigned char brightness_curve[];

/* Sends the brightness curve brightness_curve to the video chip, the same for red, green
   and blue. */
void gamma_load_default(void)
{
    int buf[2];
    int b[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, chip_video);
    b[0] = 0x100;
    jtag_scan(buf, b, jtag_mask_all, jtag_other_chips + 9, 0, 0, 0x10, 5, chip_video);
    for (i = 0; i < 256; i++) {
        b[0] = (brightness_curve[i] << 16) | (brightness_curve[i] << 8) | brightness_curve[i];
        jtag_scan(buf, b, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_video);
    }
    jtag_mode_word(0x77, video_mode_bits | 0x4000000, chip_video);
}
