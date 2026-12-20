/* FUNC 0x333F4 0x24 */
extern void dma_copy(void);
extern void dma_wait(void);

/* Copies memory with the DMA unit and waits until it is done. */
void dma_copy_and_wait(void)
{
    dma_copy();
    dma_wait();
}
