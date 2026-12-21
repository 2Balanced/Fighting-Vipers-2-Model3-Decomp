/* FUNC 0x32648 0x64 */
extern int jtag_other_chips;
extern int chip_video;
extern int jtag_mask_all[];
extern void jtag_scan();

/* Writes x to the mode word of the video chip. */
void real3d_set_video_mode(int x)
{
    int out[2];
    int v[1];

    v[0] = x | 0x4000000;
    jtag_scan(out, v, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, &chip_video);
}
