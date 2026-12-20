/* FUNC 0x56A98 0xB8 */
extern void wait_vblank(void);
extern void dma_copy_and_wait(int *, int *, int);
extern void real3d_flush(int);

/* Sends n words to the graphics board, 0x8000 in a frame. */
void send_words(int *a, int *b, int n)
{
    int i;
    int m;
    int r;

    m = n / 0x8000;
    r = n % 0x8000;
    for (i = 0; i < m; i++) {
        wait_vblank();
        dma_copy_and_wait(a, b, 0x8000);
        real3d_flush(2);
        b += 0x8000;
        a += 0x8000;
    }
    wait_vblank();
    dma_copy_and_wait(a, b, r);
    real3d_flush(2);
}
