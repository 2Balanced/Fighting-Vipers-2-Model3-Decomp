/* FUNC 0x559A8 0x5C */
extern int D_580D20, D_2750C0, D_2750BC;
extern void texture_queue_clear_first(void);
extern void texture_queue_clear(int);

/* Clears the queues of the texture loader. */
void texture_queues_init(void)
{
    int i;

    texture_queue_clear_first();
    for (i = 0; i <= 4; i++)
        texture_queue_clear(i);
    D_580D20 = 0;
    D_2750C0 = 0;
    D_2750BC = 0;
}
