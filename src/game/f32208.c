/* FUNC 0x32208 0x12C */
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern int D_580BEC, D_580E78;
extern int D_300144[], D_580C08[];
extern const unsigned char D_92C34[];

/* Sends the brightness curve D_92C34 to the video chip, the same for red, green and blue. */
void gamma_load_default(void)
{
    int buf[2];
    int b[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, D_580C08);
    b[0] = 0x100;
    jtag_scan(buf, b, D_300144, D_580BEC + 9, 0, 0, 0x10, 5, D_580C08);
    for (i = 0; i < 256; i++) {
        b[0] = (D_92C34[i] << 16) | (D_92C34[i] << 8) | D_92C34[i];
        jtag_scan(buf, b, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580C08);
    }
    jtag_mode_word(0x77, D_580E78 | 0x4000000, D_580C08);
}
