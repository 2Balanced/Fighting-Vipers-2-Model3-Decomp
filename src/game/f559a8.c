/* FUNC 0x559A8 0x5C */
extern int texture_queue_no, lzss_running, lzss_retry;
extern void texture_queue_clear_first(void);
extern void texture_queue_clear(int);

/* Clears the queues of the texture loader. */
void texture_queues_init(void)
{
    int i;

    texture_queue_clear_first();
    for (i = 0; i <= 4; i++)
        texture_queue_clear(i);
    texture_queue_no = 0;
    lzss_running = 0;
    lzss_retry = 0;
}
