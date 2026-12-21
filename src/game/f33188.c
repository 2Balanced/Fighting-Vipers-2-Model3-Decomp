/* FUNC 0x33188 0x104 */
extern int dma_buffer[];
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
    dma_buffer[0] = *p++;
    n = 3;
    while (dma_buffer[0] != -1) {
        if (b == 2)
            dma_buffer[0] += 0x8000;
        dma_buffer[1] = *p++ | (b << 24);
        dma_buffer[2] = *p++;
        real3d_send(a, dma_buffer, n);
        real3d_flush(2);
        wait_vblank();
        dma_buffer[0] = *p++;
    }
}
