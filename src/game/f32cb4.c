/* FUNC 0x32CB4 0x98 */
extern int dma_buffer[];
extern void real3d_send(int, int *, int);

void F_32CB4(void)
{
    int *p;
    int i, j;

    dma_buffer[0] = 0x80c;
    p = dma_buffer;
    p[1] = 0x80000000;
    for (i = 0; i < 128; i++)
        dma_buffer[i + 2] = (unsigned char)(i * 4);
    for (j = 128; j < 256; j++)
        dma_buffer[j + 2] = (unsigned char)((0x7F - j) * 4);
    real3d_send(0x94000000, dma_buffer, 0x102);
}
