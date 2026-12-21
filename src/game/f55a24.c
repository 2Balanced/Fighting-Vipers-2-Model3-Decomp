/* FUNC 0x55A24 0x18 */
extern int first_queue_write, first_queue_read;

/* Clears the queue that goes before the others. */
void texture_queue_clear_first(void)
{
    first_queue_write = 0;
    first_queue_read = 0;
}
