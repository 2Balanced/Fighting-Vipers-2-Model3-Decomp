/* FUNC 0x39090 0x20 */
extern int irq_frame_hook, irq_tile_04_hook, irq_tile_08_hook;

/* The interrupts of the tile generator call nothing more: clears their hooks. Nothing sets one later. */
void clear_irq_hooks(void)
{
    int zero = 0;

    irq_frame_hook = zero;
    irq_tile_04_hook = zero;
    irq_tile_08_hook = zero;
}
