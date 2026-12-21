/* FUNC 0x32BE4 0x68 */

extern int jtag_other_chips;
extern char chip_culling[];
extern void jtag_scan();

/* Ends the mode for loading models and textures without waiting. Nothing calls it. */
void real3d_loading_off_now(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 0;
    c[0] = 0xC;
    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
}
