/* FUNC 0x55FD8 0x98 */
extern int first_queue_read, first_queue_write, lzss_retry, texture_retry_queue;
extern int texture_first_jobs[];
extern void texture_load_piece(int *, int);
extern void texture_queue_clear_first(void);

/* Loads a piece of the first queue. 0 if it is empty. */
int texture_loader_step_first(void)
{
    int *tbl = texture_first_jobs;
    int i = first_queue_read;
    int *a = &tbl[i * 4];
    int b = *a;

    if (i != first_queue_write) {
        texture_load_piece(a, b);
        if (lzss_retry == 0) {
            texture_retry_queue = 0x63;
            first_queue_read = first_queue_read + 1;
            if (first_queue_read > 0xff)
                first_queue_read = lzss_retry;
        }
        return 1;
    }
    texture_queue_clear_first();
    return 0;
}
