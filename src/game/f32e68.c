/* FUNC 0x32E68 0xF8 */
extern int D_798000[];
extern void dma_copy_and_wait(int *, int *, unsigned int);

/* Copies count words to the Real3D, 0x10000 at a time through a buffer in RAM. */
void database_copy(int *dst, int *src, unsigned int count)
{
    int *p = src;
    unsigned int i;

    while (count > 0x10000) {
        for (i = 0; i < 0x10000; i++)
            D_798000[i] = *p++;
        dma_copy_and_wait(dst, D_798000, 0x10000);
        count -= 0x10000;
        dst += 0x10000;
    }
    for (i = 0; i < count; i++)
        D_798000[i] = *p++;
    dma_copy_and_wait(dst, D_798000, count);
}
