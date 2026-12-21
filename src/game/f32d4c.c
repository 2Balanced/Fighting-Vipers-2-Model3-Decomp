/* FUNC 0x32D4C 0x74 */
extern int dma_buffer[];
extern void real3d_send(int, int *, int);

void F_32D4C(unsigned int a, unsigned char *src)
{
    int *p;
    int i;

    dma_buffer[0] = 0x20c;
    p = dma_buffer;
    p[1] = (a << 6) + 0x80000000;
    for (i = 0; i < 64; i++)
        dma_buffer[i + 2] = src[i];
    real3d_send(0x94000000, dma_buffer, 0x42);
}
