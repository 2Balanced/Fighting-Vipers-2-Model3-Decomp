/* FUNC 0x33188 0x104 */
extern int D_798000[];
extern int real3d_flush(int);
extern void wait_vblank(void);
extern void real3d_send(int, int *, unsigned int);

/* Sends a list of textures in the video ROM to the Real3D: place in the ROM, header and length of
   each, up to a -1. kind goes into the header. */
void load_texture_list(int *s, int b)
{
    int *p = s;
    int a, n;

    real3d_flush(2);
    wait_vblank();
    a = *p++;
    D_798000[0] = *p++;
    n = 3;
    while (D_798000[0] != -1) {
        if (b == 2)
            D_798000[0] += 0x8000;
        D_798000[1] = *p++ | (b << 24);
        D_798000[2] = *p++;
        real3d_send(a, D_798000, n);
        real3d_flush(2);
        wait_vblank();
        D_798000[0] = *p++;
    }
}
