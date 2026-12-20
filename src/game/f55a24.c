/* FUNC 0x55A24 0x18 */
extern int D_580D30, D_580D24;

/* Clears the queue that goes before the others. */
void texture_queue_clear_first(void)
{
    D_580D30 = 0;
    D_580D24 = 0;
}
