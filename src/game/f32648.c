/* FUNC 0x32648 0x64 */
extern int D_580BEC;
extern int D_580C08;
extern int D_300144[];
extern void jtag_scan();

/* Writes x to the mode word of the video chip. */
void real3d_set_video_mode(int x)
{
    int out[2];
    int v[1];

    v[0] = x | 0x4000000;
    jtag_scan(out, v, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, &D_580C08);
}
