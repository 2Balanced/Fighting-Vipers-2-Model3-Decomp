/* FUNC 0x32334 0x114 */
extern int D_300144[], D_580C08[];
extern int D_580BEC, D_580E78;
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();

/* Sends 256 colours to the video chip's brightness table. */
void gamma_load(int *p)
{
    int d[2], s[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, D_580C08);
    s[0] = 0x100;
    jtag_scan(d, s, D_300144, D_580BEC + 9, 0, 0, 0x10, 5, D_580C08);
    for (i = 0; i < 256; i++, p++) {
        s[0] = *p;
        jtag_scan(d, s, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580C08);
    }
    jtag_mode_word(0x77, D_580E78 | 0x4000000, D_580C08);
}
